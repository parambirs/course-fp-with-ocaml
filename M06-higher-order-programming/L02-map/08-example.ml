type person = { name : string; age : int }

let people =
	[
		{ name = "Ada"; age = 36 };
		{ name = "Linus"; age = 54 };
		{ name = "Grace"; age = 85 };
	]
(* val people : person list =
  [{name = "Ada"; age = 36}; {name = "Linus"; age = 54};
   {name = "Grace"; age = 85}] *)

let names =
	List.map
		(fun p -> p.name)
		people
(*=> val names : string list = ["Ada"; "Linus"; "Grace"] *)

let descriptions =
	List.map
		(fun p -> p.name ^ " is " ^ string_of_int p.age)
		people
(* val descriptions : string list = ["Ada is 36"; "Linus is 54"; "Grace is 85"] *)

(* 
The first `map` is *projection*: pull a field out of every record. This is so
common that some libraries (Jane Street's `Core`, for instance) define a shorthand.

The second `map` is *transformation*: combine fields of each record into a derived
string.
*)
