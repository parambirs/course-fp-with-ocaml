(* 
`fold_left` is tail-recursive. OCaml will compile it to a loop. The function
uses constant stack space regardless of list length: you can fold a list of
millions of elements without trouble. Right choice when order doesn't matter, or
when the accumulator naturally fits left-to-right folding.
*)
let rec fold_left f acc = function
  | [] -> acc
  | x :: rest -> fold_left f (f acc x) rest (* recursive call in tail position *)

(* 
Contrast with fold_right:
*)
let rec fold_right f xs acc =
  match xs with
  | [] -> acc
  | h :: t -> f h (fold_right f t acc)  (* `f h (...)` does work *after* recursive call *)

(* 
The recursive call is not in tail position; each pending call lives on the stack
until its callee returns. For a list of `n` elements, `fold_right` builds a stack
of depth `n`. For lists in the millions, this overflows.
*)

(* 
So when do you reach for which?
- For tail-recursion and constant stack, use `fold_left`.
- When the natural order is right-to-left (because the operation is not associative,
  and the right grouping matches your meaning), use `fold_right`. If the list is
  short, do not worry. If the list is very long, use `List.rev` and switch to
  `fold_left`.
- A useful identity: 

    `fold_right f xs init = fold_left (fun acc x -> f x acc) init (list.rev xs)`

  The standard library's `fold_right` stays plainly recursive, but third-party
  libraries (Containers, Base) use this rev-then-`fold_left` trick for stack-safe
  right folds, and you can apply it yourself when the list is long.

In day-to-day OCaml, `fold_left` is by far the more common choice.
*)
