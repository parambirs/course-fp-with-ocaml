(* 
Two ways to get a value out of a record:
1- _dot syntax_ (like Java or Python)
2- _destructuring_ (like patterns)
*)
type point = { x : float; y : float }

let p = { x = 3.0; y = 4.0 }
(*=> val p : point = {x = 3.; y = 4.} *)

let _ = p.x
(*=> - : float = 3. *)

let _ = p.y
(*=> - : float = 4. *)

(* 
`p.x` and `p.y` are _field-access expressions_. 

The name after the dot must be a literal field name, not a computed value. You
cannot write `p.(some_expression)`.
*)

let { x; y } = p
(*=>
val x : float = 3.
val y : float = 4.
*)

let _ = x
(*=> - : float = 3. *)

let _ = y
(*=> - : float = 4. *)

(* 
The destructuring form `let { x; y } = p` works the same way as tuple destructuring
`let (x, y) = pair`. It matches the record against the pattern and binds each
name.

The shorthand `{ x; y }` desugars to `{ x = x; y = y }`: the field name on the 
left, the new local name on the right, with the convention that they match when
no rename is needed.

You can rename while destructuring:
*)
let { x = ax; y = ay } = p
(*=>
val ax : float = 3.
val ay : float = 4.
*)

(* 
Now the locals are called `ax` and `ay`. This is useful when you are pulling
fields from two records in the same scope and need to distinguish them.
*)
