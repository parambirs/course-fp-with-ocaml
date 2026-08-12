(* 
Records are immutable by default. To "modify" a field, you build a _new_ record
that differs from the old one in just that field. OCaml gives you a syntactic
shortcut for this, called _functional update_:
*)
type point = { x : float; y : float }

let p = { x = 3.0; y = 4.0 }
(*=> val p : point = {x = 3.; y = 4.} *)

let p2 = { p with y = 10.0 }
(*=> val p2 : point = {x = 3.; y = 10.} *)

(* 
The expression `{ p with y = 10.0 }` produces a new record whose fields are the
same as `p`'s, except `y` is `10.0`. The original `p` is unchanged.
*)
let _ = p.y
(*=> - : float = 4. *)

let _ = p2.y
(*=> - : float = 10. *)

(* 
This buys you the same property we discussed for shadowing: _equational reasoning_.
The value `p` is what it is forever. Once you have a record, you can reason about
it without worrying that some other code path mutated it.

The mechanism is _not_ free: OCaml allocates a new record and copies the unchanged
fields. For most records this is imperceptible; for performance-critical inner
loops on large records, you may eventually want mutable fields.
*)