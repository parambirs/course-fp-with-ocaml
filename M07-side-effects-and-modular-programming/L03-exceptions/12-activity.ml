(* 
Write `find_first : ('a -> bool) -> 'a list -> 'a` that returns the first 
element matching the predicate, raising `Not_found` if none does. Then write 
`find_first_opt` _using_ `find_first` as a wrapper, returning `None` instead of 
raising.
*)

let rec find_first p xs = 
  match xs with
  | [] -> raise Not_found 
  | x :: rest -> if (p x) then x else find_first p rest
(*=> val find_first : ('a -> bool) -> 'a list -> 'a = <fun> *)

let find_first_opt p xs =
  try Some(find_first p xs) with Not_found -> None
(*=> val find_first_opt : ('a -> bool) -> 'a list -> 'a option = <fun> *)

let _ = find_first_opt (fun n -> n > 5) [ 1; 7; 3 ]
(*=> - : int option = Some 7 *)

let _ = find_first_opt (fun n -> n > 100) [ 1; 7; 3 ]
(*=> - : int option = None *)

(* 
The `find_first_opt` definition is the standard pattern for turning a raising
function into an optional one (when you want to expose both APIs): 
wrap the call in a `try`, and convert the exception into `None`. This is exactly 
how the standard library's `_opt` forms are typically defined (e.g. `List.find`
and `List.find_opt`).
*)

(* 
You can also go the other way (a raising version from an optional version) with
a `match`:
*)
let find_first p xs =
  match find_first_opt p xs with
  | Some x -> x
  | None -> raise Not_found

(* 
Either direction works; pick the one whose implementation is easier to read for
your case.
*)
