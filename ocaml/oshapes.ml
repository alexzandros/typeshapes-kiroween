(* oshapes: type-check OCaml source read from stdin and print the inferred
   types as JSON on stdout, so the Cuis image can draw them as shapes.

   Output: {"version":1,"items":[ item, ... ]}
     item = {"kind":"val","name":..,"printed":..,"type":TYPE}
          | {"kind":"type","name":..,"params":[TYPE..], one of
               "variant":[{"name":..,"args":[TYPE..]} | {"name":..,"record":[FIELD..]}]
               "record":[FIELD..]   "alias":TYPE   "abstract":true }
          | {"kind":"error","message":.., optionally "got":TYPE,"expected":TYPE}
            (got/expected: the two shapes that do not fit, for type clashes)
     FIELD = {"name":..,"mutable":bool,"type":TYPE}
     TYPE  = {"k":"var","name":"a"}
           | {"k":"arrow","label":"" | "l" | "?l","arg":TYPE,"res":TYPE}
           | {"k":"tuple","items":[TYPE..]}
           | {"k":"con","name":"int","args":[TYPE..]}
           | {"k":"object","open":bool,"methods":[{"name":..,"type":TYPE}..]}
           | {"k":"unsupported","printed":..}
*)
open Types

let version = 1

(* JSON string literal. *)
let json_string s =
  let b = Buffer.create (String.length s + 2) in
  Buffer.add_char b '"';
  String.iter
    (fun c ->
      match c with
      | '"' -> Buffer.add_string b "\\\""
      | '\\' -> Buffer.add_string b "\\\\"
      | '\n' -> Buffer.add_string b "\\n"
      | '\r' -> Buffer.add_string b "\\r"
      | '\t' -> Buffer.add_string b "\\t"
      | c when Char.code c < 0x20 ->
          Buffer.add_string b (Printf.sprintf "\\u%04x" (Char.code c))
      | c -> Buffer.add_char b c)
    s;
  Buffer.add_char b '"';
  Buffer.contents b

let json_list f xs = "[" ^ String.concat "," (List.map f xs) ^ "]"

(* Map left to right, so type variables are named in reading order. *)
let map_in_order f xs = List.rev (List.fold_left (fun acc x -> f x :: acc) [] xs)

let printed_type t = Format.asprintf "%a" Printtyp.type_scheme t

(* [names] maps type-variable ids to letters, shared within one item. *)
let rec ty names t =
  match get_desc t with
  | Tvar n | Tunivar n ->
      let id = get_id t in
      let name =
        match List.assoc_opt id !names with
        | Some x -> x
        | None ->
            let x =
              match n with
              | Some s -> s
              | None -> String.make 1 (Char.chr (97 + (List.length !names mod 26)))
            in
            names := (id, x) :: !names;
            x
      in
      Printf.sprintf {|{"k":"var","name":%s}|} (json_string name)
  | Tarrow (lbl, a, b, _) ->
      let label =
        match lbl with Nolabel -> "" | Labelled s -> s | Optional s -> "?" ^ s
      in
      let a = ty names a in
      let b = ty names b in
      Printf.sprintf {|{"k":"arrow","label":%s,"arg":%s,"res":%s}|}
        (json_string label) a b
  | Ttuple ts ->
      Printf.sprintf {|{"k":"tuple","items":[%s]}|}
        (String.concat "," (map_in_order (fun (_, t) -> ty names t) ts))
  | Tconstr (p, args, _) ->
      Printf.sprintf {|{"k":"con","name":%s,"args":[%s]}|}
        (json_string (Path.name p))
        (String.concat "," (map_in_order (ty names) args))
  | Tobject (fields, _) ->
      let rec walk t acc =
        match get_desc t with
        | Tfield (n, kind, ft, rest) -> (
            match field_kind_repr kind with
            | Fpublic ->
                let ft = ty names ft in
                walk rest
                  (Printf.sprintf {|{"name":%s,"type":%s}|} (json_string n) ft
                  :: acc)
            | _ -> walk rest acc)
        | Tnil -> (List.rev acc, false)
        | _ -> (List.rev acc, true)
      in
      let methods, is_open = walk fields [] in
      Printf.sprintf {|{"k":"object","open":%b,"methods":[%s]}|} is_open
        (String.concat "," methods)
  | Tpoly (t, _) -> ty names t
  | _ ->
      Printf.sprintf {|{"k":"unsupported","printed":%s}|}
        (json_string (printed_type t))

let field names l =
  let t = ty names l.ld_type in
  Printf.sprintf {|{"name":%s,"mutable":%b,"type":%s}|}
    (json_string (Ident.name l.ld_id))
    (l.ld_mutable = Asttypes.Mutable)
    t

let item = function
  | Sig_value (id, vd, _) ->
      let printed = printed_type vd.val_type in
      Some
        (Printf.sprintf {|{"kind":"val","name":%s,"printed":%s,"type":%s}|}
           (json_string (Ident.name id))
           (json_string printed)
           (ty (ref []) vd.val_type))
  | Sig_type (id, td, _, _) ->
      let names = ref [] in
      let params = json_list Fun.id (map_in_order (ty names) td.type_params) in
      let body =
        match td.type_kind with
        | Type_variant (cs, _) ->
            let constructor cd =
              let payload =
                match cd.cd_args with
                | Cstr_tuple ts ->
                    Printf.sprintf {|"args":%s|}
                      (json_list Fun.id (map_in_order (ty names) ts))
                | Cstr_record ls ->
                    Printf.sprintf {|"record":%s|}
                      (json_list Fun.id (map_in_order (field names) ls))
              in
              Printf.sprintf {|{"name":%s,%s}|}
                (json_string (Ident.name cd.cd_id))
                payload
            in
            Printf.sprintf {|"variant":%s|}
              (json_list Fun.id (map_in_order constructor cs))
        | Type_record (ls, _) ->
            Printf.sprintf {|"record":%s|}
              (json_list Fun.id (map_in_order (field names) ls))
        | _ -> (
            match td.type_manifest with
            | Some t -> Printf.sprintf {|"alias":%s|} (ty names t)
            | None -> {|"abstract":true|})
      in
      Some
        (Printf.sprintf {|{"kind":"type","name":%s,"params":%s,%s}|}
           (json_string (Ident.name id))
           params body)
  | _ -> None

(* For "this has type X but was expected of type Y" errors, the two shapes that
   do not fit: the outermost difference in the unification trace. *)
let clash_of_exn = function
  | Typecore.Error
      (_, _, (Typecore.Expr_type_clash (err, _, _) | Typecore.Pattern_type_clash (err, _)))
    ->
      List.find_map
        (function
          | Errortrace.Diff { Errortrace.got; expected } -> Some (got.Errortrace.ty, expected.Errortrace.ty)
          | _ -> None)
        err.Errortrace.trace
  | _ -> None

let error_item exn =
  let message = Format.asprintf "%a" Location.report_exception exn in
  match clash_of_exn exn with
  | Some (got, expected) ->
      let names = ref [] in
      let got = ty names got in
      let expected = ty names expected in
      Printf.sprintf {|{"kind":"error","message":%s,"got":%s,"expected":%s}|}
        (json_string message) got expected
  | None -> Printf.sprintf {|{"kind":"error","message":%s}|} (json_string message)

let () =
  let src = In_channel.input_all stdin in
  (* Warnings would go to stderr and say nothing about shapes: turn them off. *)
  ignore (Warnings.parse_options false "-a");
  (* The release bundle ships the stdlib .cmi files in ocaml/stdlib, next to
     ocaml/_build where this program lives. Use them unless OCAMLLIB says
     otherwise, so the bundle never depends on the path it was built at. *)
  let bundled =
    Filename.concat (Filename.dirname (Filename.dirname Sys.executable_name)) "stdlib"
  in
  if Sys.getenv_opt "OCAMLLIB" = None
     && Sys.file_exists (Filename.concat bundled "stdlib.cmi")
  then begin
    Clflags.no_std_include := true;
    Clflags.include_dirs := [ bundled ]
  end;
  let out = ref [] in
  let emit j = out := j :: !out in
  (try
     (* Loading the standard library fails when OCAMLLIB points nowhere:
        report that as an item too, so the image can show it. *)
     Compmisc.init_path ();
     let env = ref (Compmisc.initial_env ()) in
     let lexbuf = Lexing.from_string src in
     Location.init lexbuf "input";
     Parse.use_file lexbuf
     |> List.iter (function
          | Parsetree.Ptop_def phrase -> (
              try
                let _, sg, _, _, env' = Typemod.type_toplevel_phrase !env phrase in
                env := env';
                List.iter (fun i -> Option.iter emit (item i)) sg
              with exn -> emit (error_item exn))
          | Parsetree.Ptop_dir _ -> ())
   with exn -> emit (error_item exn));
  Printf.printf "{\"version\":%d,\"items\":[\n%s]}\n" version
    (String.concat ",\n" (List.rev !out))
