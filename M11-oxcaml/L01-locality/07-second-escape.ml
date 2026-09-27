type point = { x : float; y : float }

(* 
Returning a stack value is one way to make it escape; storing it into a longer-
lived cell is another, and the compiler catches it the same way.
*)
let storage : point ref = ref { x = 0.0; y = 0.0 }

(* 
The mistake:
*)
let store_local () =
  let p = stack_ { x = 1.0; y = 2.0 } in
  storage := p
(*=> 
Error: This value is "local" because it is "stack_"-allocated.
       However, the highlighted expression is expected to be "global". *)

(* 
`storage` is a global mutable cell. Anything assigned into it must also be
global, because the cell will outlive whatever scope performed the assignment.

The mental model is: every `stack_` allocation lives in a **region**, and the
function's region disappears when the function returns. A reference to memory in
that region would become a dangling pointer; the compiler refuses to let one
escape, whether the escape is by return or by store.
*)
