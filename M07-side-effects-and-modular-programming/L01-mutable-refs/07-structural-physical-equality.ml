(* 
Given two refs, how do you ask whether they are _the same cell_ versus _cells
that happen to hold equal contents_? OCaml has two operators for this:
- `=` is **structural** equality: it walks the two values comparing them piece
  by piece.
- `==` is **physical** equality: it asks whether the two operands are the exact
  same heap-allocated object.

The rule on refs is:
- `r1 = r2` (structural) iff `!r1 = !r2`. Two refs are structurally equal exactly
  when their contents are.
- `r1 == r2` (physical) iff `r1` and `r2` name the same cell, i.e., the two are
  aliases.

So, `ref 5 = ref 5` is _true_ even though the two `ref 5`s are separate allocations,
but `ref 5 == ref 5` is _false_.
*)
let a = ref 5
let b = ref 5   (* fresh allocation, same contents *)
let c = a       (* alias: same cell *)

let _ = a = b   (* true: contents match *)
(*=> - : bool = true *)

let _ = a == b  (* false: different cells *)
(*=> - : bool = false *)

let _ = a == c  (* true: same cell *)
(*=> - : bool = true *)

(* 
A richer worked example that exercises both axes (aliasing of refs and sharing
of list contents) at once:
*)
let l1 = [ 1; 2; 3 ]
let l2 = l1           (* alias: same list *)
let l3 = [ 1; 2; 3 ]  (* fresh allocation, equal contents *)
let r1 = ref l1
let r2 = r1           (* alias: same ref cell *)
let r3 = ref l3       (* fresh ref cell *)

(* 
`l1 = l2` and `l1 = l3` are both true: structural equality walks the contents,
and all three lists are `[ 1; 2; 3 ]`.
*)
let _ = l1 = l2
(*=> - : bool = true *)

let _ = l1 = l3
(*=> - : bool = true *)

(* 
`l1 == l2` is true (same allocation) but `l1 == l3` is false (two separate
allocations with equal contents)
*)
let _ = l1 == l2
(*=> - : bool = true *)

let _ = l1 == l3
(*=> - : bool = false *)

(* 
`r1 = r2` and `r1 = r3` are both true: structural equality on refs compares
contents, and both cells hold an equal list.
*)
let _ = r1 = r2
(*=> - : bool = true *)

let _ = r1 = r3
(*=> - : bool = true *)

(* 
`r1 == r2` is true (aliased to the same cell) but `r1 == r3` is false (two
different cells).
*)
let _ = r1 == r2
(*=> - : bool = true *)

let _ = r1 == r3
(*=> - : bool = true *)

(* 
A useful rule of thumb. `==` is rarely what you want. Reach for `==` when you
genuinely need to know "are these two names for the *same* mutable cell?", which
happens in aliasing-aware code (caches keyed by identity, cycle detection, 
breaking circular print). For everything else, use `=`.
*)
