(* 
A `unit -> 'a` thunk is the cheapest way to delay evaluation, but it has one
cost: every time you force it, the body runs again.
*)
let t () =
  print_endline "running thunk";
  10 + 20
(*=> val t : unit -> int = <fun> *)

let _ = t ()
(*=>
running thunk
- : int = 30 *)

let _ = t ()
(*=>
running thunk
- : int = 30 *)

(* 
For a pure, cheap body that is harmless; for an expensive computation it is
wasteful, and for an effect you wanted to happen once it is a bug.
*)

(* 
OCaml has a built-in primitive for _memoized_ delay: the `lazy` keyword.
`lazy e` constructs a value of type `'a Lazy.t` that wraps the expression e
_unevaluated_. The first time the value is forced (with `Lazy.force`), `e`
runs and the result is _cached_ (this caching is what "memoization" means);
every subsequent force returns the cached value without running `e`.
*)
let v =
  lazy
    (print_endline "running lazy";
     10 + 20)
(*=> val v : int lazy_t = <lazy> *)

let _ = Lazy.force v  (* The result and a "has been forced" flag are stored inside the `Lazy.t` *)
(*=> 
running lazy
- : int = 30 *)

let _ = Lazy.force v  (* The body did not run again: the cached value is reused. *)
(*=> - : int = 30 *)

(* 
The `lazy` keyword is syntactic sugar; internally `'a Lazy.t` is a small
mutable record (the cache lives in a `ref` slot inside). Forcing reads the slot;
if empty, it runs the body and fills it. 
*)
