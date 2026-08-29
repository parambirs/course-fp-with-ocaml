(* 
`map` returns a list. `filter` returns a list. `fold` returns *anything*: a 
number, a string, a record, another list, a tree. If the answer to your problem
is computed by walking the elements of a list and combining them somehow, `fold`
is the tool.

It is the most general of the three canonical higher-order list functions, you
can write both `map` and `filter` on top of `fold`.
*)

(* 
Start from two concrete recursive functions that share a pattern and abstract 
the pattern.
*)
let rec sum = function
  | [] -> 0
  | h :: t -> h + sum t
(*=> val sum : int list -> int = <fun> *)

let rec all_true = function
  | [] -> true
  | h :: t -> h && all_true t
(*=> val all_true : bool list -> bool = <fun> *)

let _ = sum [ 1; 2; 3 ]
(*=> - : int = 6 *)

let _ = all_true [ true; true; false ]
(*=> - : bool = false *)

(* 
Same shape, two differences:
- The base case returns a different value: `0` for `sum`, `true` for `all_true`
- The combining step uses a different operator: `+` for `sum`, `&&` for `all_true`

Both differences need to be parameterised: `init` (the initial accumulator) and
`f` (the operator/function)
*)
let rec reduce f init = function
  | [] -> init
  | h :: t -> (f h) (reduce f init t)
(*=> val reduce : ('a -> 'b -> 'b) -> 'b -> 'a list -> 'b = <fun> *)

let sum = reduce (+) 0
(*=> val sum : int list -> int = <fun> *)

let all_true = reduce (&&) true
(*=> val all_true : bool list -> bool = <fun> *)
