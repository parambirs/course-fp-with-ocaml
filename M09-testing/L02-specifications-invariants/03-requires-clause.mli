(* 
The `index_of` spec in the previous example has a hole: what if `x` does not
occur in `xs` at all? The function as specified is _partial_: it is only
meaningful on part of its input space. Every partial function forces the spec
writer to make a decision, and there are three honest options.
*)

(* 
The first option is to _restrict the domain_. Add a _requires clause_, a
precondition, declaring those inputs out of bounds:
*)
(** [index_of x xs] is the position of the first occurrence of
    [x] in [xs], counting from zero. 
    Requires: [x] occurs in [xs]. *)
val index_of : 'a -> 'a list -> int
(* 
Now the contract says: if you call this with an `x` not in `xs`, anything may
happen. An exception, a wrong answer, an infinite loop; all of it is the 
_client_'s fault, by contract. The implementer gains freedom and speed (no 
checking); the client gains an obligation.

This is a reasonable trade exactly when the client can establish the 
precondition cheaply.
*)

(* 
The second option is to make the function _total_ by raising: it now has defined
behaviour on every input, and the spec must say which exception and when. That
is the _raises clause_:
*)
(** [index_of x xs] is the position of the first occurrence of
    [x] in [xs], counting from zero. 
    Raises: [Not_found] if [x] does not occur in [xs]. *)
val index_of : 'a -> 'a list -> int
(* 
Note: the check for "not found" must actually happen, in every build, because
some client may rely on catching `Not_found`. A raises clause is a promise, not
a warning.
*)

(* 
The third option is the most OCaml-flavoured one: _change the type_ so the
partiality shows up in the signature itself.
*)
(** [index_of_opt x xs] is [Some i] where [i] is the position of the first 
    occurrence of [x] in [xs], or [None] if [x] does not occur. *)
val index_of_opt : 'a -> 'a list -> int option
(* 
Now the "missing" case is not a comment; it is a constructor. The client cannot
forget it, because pattern-match exhaustiveness will not let them. This is the
standard library's own resolution: `List.find` raises, `List.find_opt` returns
an option, and the pair of them is the raises-versus-types decision offered as
a menu.
*)
