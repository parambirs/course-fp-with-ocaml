(* 
`reduce` is, with a tiny renaming, the standard library function `List.fold_right`.
The renaming: people conventionally write `acc` instead of `init` for the 
accumulator argument, and put the list before the accumulator.
*)
let rec fold_right f xs acc =
  match xs with
  | [] -> acc
  | h :: t -> f h (fold_right f t acc)
(*=> val fold_right : ('a -> 'b -> 'b) -> 'a list -> 'b -> 'b = <fun> *)

let _ = fold_right (+) [ 1; 2; 3 ] 0
(*=> - : int = 6 *)

let _ = fold_right (^) [ "a"; "b"; "c" ] ""
(*=> - : string = "abc" *)

(* 
Type: 
    
    ('a -> 'acc -> 'acc) -> 'a list -> 'acc -> 'acc

`f` takes an *element first*, then the accumulator.
The accumulator goes on the right; that's the "right" in the name.
*)

(* 
What `fold_right` computes:

The name "fold right" comes from how the operator gets associated. 
For

    fold_right f [a; b; c] init

the computation unfolds as:

    f a (f b (f c init))

That is, the rightmost element is combined first with the initial accumulator,
then that result with the next element, and so on inward. (The recursion walks
the list left-to-right to _reach_ the empty tail, but the arithmetic happens on
the way back, rightmost element first).

A useful way to picture this: a list value is a chain of cons cells terminated
by `[]`. The fold _replaces every cell in that chain_: each `::` becomes a call
to `f`, and the terminal `[]` becomes `init`.

Folding right a four-element list `x1 :: x2 :: x3 :: x4 :: []` with `(+)` and `0`
produces `x1 + x2 + x3 + x4 + 0`.

Pick `(fun x acc -> f x :: acc)` and `[]` for some function `f`: you get `map`.
Pick `(fun x acc -> if p x then x :: acc else acc)` and `[]`: you get `filter`.

Folds are very general.
*)
