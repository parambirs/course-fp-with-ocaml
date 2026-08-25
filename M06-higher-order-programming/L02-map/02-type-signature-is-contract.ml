(* 
Look at the type signature:

	val map : ('a -> 'b) -> 'a list -> 'b list

It says four useful things at once.

First, **input and output element types can differ**. So we can map `int list`
to `string list` with `string_of_int`:
*)
let _ = List.map string_of_int [ 1; 2; 3 ]
(*=> - : string list = ["1"; "2"; "3"] *)

(* 
Second, **the function is polymorphic**. A single `List.map` works for `int list
-> int list`, `int list -> string list`, `string list -> int list`, anything.
The compiler infers the specific `'a` and `'b` from the function and the list
you pass in.

Third, **the result is a list**. 

Fourth, **the result has the same length as the input**. The implementation makes
one output element per input element. If you want a different length, you want a
different function: `filter` (drops elements), `filter_map` (drops and transforms),
or `fold_left` (returns anything you want).

Once you internalise what a type signature is telling you, you can predict the
rough shape of a function before reading its body. With higher-order functions,
this is most of the battle: the type signature does much of the documenting work.
*)
let _ = List.map (fun x -> x * 2) [ 1; 2; 3 ]
(*=> - : int list = [2; 4; 6] *)

let _ = List.map string_of_int [ 1; 2; 3 ]
(*=> - : string list = ["1"; "2"; "3"] *)
(* 
Because OCaml functions are first-class values, we pass the `string_of_int`
function directly by name without writing a lambda.
*)


let _ = List.map String.length [ "hello"; "world"; "!" ]
(*=> - : int list = [5; 5; 1] *)
