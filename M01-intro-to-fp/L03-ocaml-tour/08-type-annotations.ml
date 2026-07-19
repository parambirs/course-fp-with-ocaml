(* You _can_ write explicit type annotations. They are not required and are
usually omitted, but they are sometimes useful. *)

let double (x : int) : int = x + x
(*=> val double : int -> int = <fun> *)

let triple : int -> int = fun x -> x + x + x
(*=> val triple : int -> int = <fun> *)

(* The `fun x -> ...` syntax is OCaml's lambda *)

(* The OCaml community convention is to leave type annotations off local helpers
and put them on top-level functions in a module's public interface (its `.mli` 
file). Annotations on public APIs are documentation. *)