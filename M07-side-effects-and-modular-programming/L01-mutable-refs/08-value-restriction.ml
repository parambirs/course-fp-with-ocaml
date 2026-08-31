(* 
Value restriction - mutation and polymorphism do not quite get on. 
*)
let r = ref []
(*=> val r : '_weak1 list ref = {contents = []} *)

(* 
The toplevel reports `_weak1 list ref`, not `'a list ref`. The underscore in
`'weak1` marks this as a _weakly_ polymorphic type: `r` may be used at _one_
element type, not many, and OCaml will infer which one from the first use.
*)
let () = r := [ 1 ]

let _ = !r
(*=> - : int list = [1] *)
(* r is now int list ref *)

(* 
After `r := [ 1 ]`, the type of `r` is locked to `int list ref`. A subsequent
attempt to push a string in would be rejected at compile time. This rule is
called the **value restriction**, and it exists to plug a hole in type safety.

The hole, if there were no value restriction: a single cell could be used at
two different types at once, and the type system would let you read out an `int`
as a `string`.
*)
(* hypothetical: this would compile if there were no value restriction, and
   crash at runtime *)
let r : 'a list ref = ref [] in
let r_int : int list ref = r in
let r_str : string list ref = r in
r_int := [ 1 ];
print_endline (List.hd !r_str)
(*=>
Error: The value r has type int list ref
       but an expression was expected of type string list ref
       Type int is not compatible with type string  *)

(* 
The value restriction is the type system's way of refusing to compile the
program in the first place: by demoting `'a` to `_weak1` when a polymorphic
type is created by something other than a value, it forces every use of `r` to
agree on one element type.
*)

(* 
The restriction can occasionally bite when it does not need to. A common case is
a partial application that _would_ be safely polymorphic, but the syntactic
check that implements the rule does not see that. For example:
*)
let map_id = List.map (fun x -> x)
(*=> val map_id : '_weak2 list -> '_weak2 list = <fun> *)

(* 
`map_id` is morally `fun xs -> List.map (fun x -> x) xs`, which _would_ be safely
polymorphic. But the RHS of the `let` is a function _application_ (`List.map
applied_to_one_arg`), not a syntactic function _value_, so the restriction kicks
in and `'a` collapses to `_weak2`.

The standard workaround is to add an explicit parameter, restoring the right-hand
side to the form of a function value:
*)
let map_id xs = List.map (fun x -> x) xs
(*=> val map_id : 'a list -> 'a list = <fun> *)

(* 
Now the RHS _is_ a function value (`let f x = e` desugars to `let f = fun x -> e`),
and `map_id` gets its full polymorphism back.

Lifting an argument like this is called _eta-expansion_.
*)
