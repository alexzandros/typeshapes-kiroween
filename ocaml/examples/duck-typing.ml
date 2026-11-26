(* Duck typing, checked before the program runs.
   In Python or Ruby, talk(42) fails at run time. Here it never gets that far. *)

let duck = object method speak = "quack" method legs = 2 end;;
let robot = object method speak = "beep" method battery = 0.8 end;;
let rock = object method weight = 12.5 end;;

(* Anything with at least a #speak button fits this socket. *)
let talk thing = thing#speak;;

let a = talk duck;;
let b = talk robot;;

(* The rock has no #speak button: the shapes do not fit. *)
let c = talk rock;;

(* A list holds one shape. A duck and a robot both have #speak, but they
   are different puppets, so only the part they share can go in one list. *)
let speakers = [ (duck :> < speak : string >); (robot :> < speak : string >) ];;
let all_talk = List.map talk speakers;;
