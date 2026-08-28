(* 
`filter`: keep what passes the predicate

- `filter p xs`: keep the elements for which `p` is `true`, drop the rest.
- Type: `('a -> bool) -> 'a list -> 'a list`. No transformation; only selection.
- The predicate is a `bool`-returning function

The pair `map` + `filter` covers much of everyday list manipulation.
*)

(* 
Writing `filter` from scratch.

Let us start from two concrete functions that share a shape:
*)
let rec evens = function
  | [] -> []
  | h :: t -> if h mod 2 = 0 then h :: evens t else evens t
(*=> val evens : int list -> int list = <fun> *)

let rec positives = function
  | [] -> []
  | h :: t ->
    if h > 0 then h :: positives t else positives t
(*=> val positives : int list -> int list = <fun> *)

let _ = evens [ 1; 2; 3; 4 ]
(*=> - : int list = [2; 4] *)

let _ = positives [ -2; 0; 3; -1; 5 ]
(*=> - : int list = [3; 5] *)

(* 
Both walk a list. Both keep an element if some condition is true and drop it
otherwise. The condition is the only thing that differs. Factor the condition
out as a parameter `p` (for *predicate*):
*)
let rec filter p = function
  | [] -> []
  | h :: t -> if p h then h :: filter p t else filter p t
(*=> val filter : ('a -> bool) -> 'a list -> 'a list = <fun> *)

let _ = filter (fun x -> x mod 2 = 0) [ 1; 2; 3; 4; 5 ]
(*=> - : int list = [2; 4] *)

(* 
Now `evens` and `positives` collapse to one-liners:
*)
let evens = filter (fun x -> x mod 2 = 0)
(*=> val evens : int list -> int list = <fun> *)

let positives = filter (fun x -> x > 0)
(*=> val positives : int list -> int list = <fun> *)

(* 
The standard library calls this function `List.filter`, and is also stack-safe 
on long lists.

The output is always a *sublist* of the input, in the same order. The relative
order of the elements is preserved: filter never reshuffles.
*)
let _ = List.filter (fun n -> n > 5) [3; 7; 1; 8; 2; 9 ]
(*=> - : int list = [7; 8; 9] *)

let _ = 
  List.filter
    (fun s -> String.length s > 3)
    [ "hi"; "hello"; "ok"; "world" ]
(*=> - : string list = ["hello"; "world"] *)

(* 
The argument order matters: predicate first, list second. This is consistent
with `List.map` (function first, list second) and with `List.fold_left` (function
first, accumulator second, list third). The convention is that "the part that
varies between calls" (the function argument) comes first; the list comes last.
This lets you partially apply the function argument and get back a useful
specialized function, like `evens = filter (...)` above; the rule of thumb is
"data goes last".
*)
