(* Bugs a dynamic language finds in production, and OCaml finds while you type. *)

(* "undefined is not a function": a missing value is its own shape, option,
   and it does not fit where a string is expected. *)
let find_user id = if id = 1 then Some "ada" else None;;
let greeting = "hello " ^ find_user 1;;

(* Handling both rows of the option card makes the shapes fit. *)
let greeting_ok =
  match find_user 1 with Some name -> "hello " ^ name | None -> "hello stranger";;

(* Adding a string to a number. *)
let total = List.fold_left ( + ) 0 [ "1"; "2"; "3" ];;

(* Calling a function with its arguments swapped. *)
let repeat (n : int) (s : string) = String.concat "" (List.init n (fun _ -> s));;
let oops = repeat "ha" 3;;

(* Forgetting that a field can change. *)
type account = { owner : string; mutable balance : float };;
let deposit acct amount = acct.balance <- acct.balance +. amount;;
let rename acct name = acct.owner <- name;;
