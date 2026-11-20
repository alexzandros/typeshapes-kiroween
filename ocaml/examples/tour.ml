(* A tour of the shapes, aimed at programmers coming from dynamic languages. *)

(* Base types *)
let answer = 42;;
let pi = 3.14159;;
let greeting = "hello";;
let ready = true;;
let initial = 'k';;
let nothing = ();;

(* Functions are machines: an input socket and an output plug *)
let shout s = String.uppercase_ascii s ^ "!";;
let add x y = x + y;;

(* Ghosts: generic code works for any shape, but keeps it consistent *)
let id x = x;;
let first (a, _) = a;;
let compose f g x = f (g x);;
let map = List.map;;

(* Containers *)
let scores = [ 90; 72; 100 ];;
let maybe_user = Some "ada";;
let counter = ref 0;;

(* Your own shapes *)
type suit = Hearts | Diamonds | Clubs | Spades;;
type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree;;
type person = { name : string; mutable age : int };;
let birthday p = p.age <- p.age + 1;;

(* Objects: duck typing, checked before the program runs *)
let duck = object method speak = "quack" method legs = 2 end;;
let robot = object method speak = "beep" method battery = 0.8 end;;
let talk thing = thing#speak;;

(* The shapes that do not fit *)
let broken = 1 + "2";;
let also_broken = talk 42;;
