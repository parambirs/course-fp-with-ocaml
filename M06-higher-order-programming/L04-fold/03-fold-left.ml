(* 
There is a second flavour of fold, called `fold_left`, that combines elements
from the *left* instead of the *right*. 

Where `fold_right` parenthesizes rightward `(f a (f b (f c init)))`, 
`fold_left` parenthesizes leftward `(f (f (f init a) b) c)`.
*)
let rec fold_left f acc = function
  | [] -> acc
  | x :: rest -> fold_left f (f acc x) rest
(*=> val fold_left : ('a -> 'b -> 'a) -> 'a -> 'b list -> 'a = <fun> *)

let _ = fold_left (+) 0 [ 1; 2; 3; 4 ]
(*=> - : int = 10 *)

(* 
Type:   ('acc -> 'a -> 'acc) -> 'acc -> 'a list -> 'acc

The function combines the running accumulator with the next element to produce
the new accumulator.
Note: accumulator comes *first* in the function; element second.

There are two differences from `fold_right`:
1. The argument order of the combining function is swapped.
2. The list argument is in a different position. 

A side-by-side reminder:
                    combining function `f`                call shape
`fold_right`  `'a -> 'acc -> 'acc` (element, acc)   `fold_right f xs init`
`fold_left`   `'acc -> 'a -> 'acc` (acc, element)   `fold_left f init xs`

Mnemonic: in `fold_X`, the accumulator sits on the `X` side, both inside `f`
and in the call.
*)

(* 
For `fold_left (+) 0 [1; 2; 3]`, the unfolding is `((0 + 1) + 2) + 3`, which is
`6`. For addition, this gives the same answer as `fold_right`: both produce `6`.
That is because `+` is _associative_ (the same result regardless of how you
parenthesise) and the initial accumulator `0` is the _identity_ (adding `0` does
not change the result).

For a non-associative operator, the two folds disagree. Subtraction is the 
textbook example:
*)
let _ = List.fold_right (-) [ 10; 3; 1] 0 (* 10 - (3 - (1 - 0)) *)
(*=> - : int = 8 *)

let _ = List.fold_left (-) 0 [ 10; 3; 1]  (* ((0 - 10) - 3) - 1 *)
(*=> - : int = -14 *)

(* 
When this happens, you have to pick the fold direction that matches the meaning
you want.
*)
