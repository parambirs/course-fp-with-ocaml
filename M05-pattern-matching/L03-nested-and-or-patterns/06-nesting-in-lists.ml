(* 
A list is built from `[]` (empty) and `::` (cons), and most list-processing
functions pattern-match on those constructors. 

Here's "the first component of the first pair":
*)
let head_fst = function
	| (x, _) :: _ -> Some x
	| [] -> None
(*=> val head_fst : ('a * 'b) list -> 'a option = <fun> *)

let _ = head_fst [ (1, "a"); (2, "b"); (3, "c") ]
(*=> - : int option = Some 1 *)

let _ = head_fst []
(*=> - : 'a option = None *)

(* 
- Pattern `(x, _) :: _` matches a non-empty list whose head is a pair
- Binds the first component of that head to `x`
- Three nested patterns: Cons at the top, Tuple in the head position, Variable x
	and wildcard _ inside the tuple.
*)

(* 
You can go deeper. A pattern can extract the _second_ element too:
*)
let first_two = function
	| a :: b :: _ -> Some (a, b)
	| _ -> None
(*=> val first_two : 'a list -> ('a * 'a) option = <fun> *)

let _ = first_two [ 10; 20; 30 ]
(*=> - : (int * int) option = Some (10, 20) *)

let _ = first_two [ 10 ]
(*=> - : (int * int) option = None *)

let _ = first_two []
(*=> - : ('a * 'a) option = None *)

(* 
Reading nested patterns: Peel from the outside, and name what you see at each
layer. With practice you will start to see the shape instinctively. Until then,
a useful exercise is to say the pattern out loud:

"`(x, _) :: _`: a list whose head is a pair, the first component of the pair
bound to `x`, the rest of the pair and the rest of the list ignored."
*)
