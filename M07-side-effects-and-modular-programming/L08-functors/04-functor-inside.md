# What does the functor look like inside?

Conceptually, `Map.Make` is defined something like this:

```ocaml
module Make (Key : sig
  type t
  val compare : t -> t -> int
end) = struct
  type key = Key.t
  type 'a t = ... (* balanced tree implementation *)
  let empty = ...
  let add k v m = ...
  let find k m = ...
  let find_opt k m = ...
end
```

(`Make` lives inside the standard library's `Map` module, so you write 
`Map.Make`).

Inside `Make`, the type `Key.t` and the function `Key.compare` are available; 
the body of the functor implements the map (with a balanced binary search tree, 
for the standard library's `Map`), referring to `Key.compare` for ordering 
comparisons.

The functor decides "I need a key type and a comparison on it"; the user supplies
those; the functor returns a full map.
