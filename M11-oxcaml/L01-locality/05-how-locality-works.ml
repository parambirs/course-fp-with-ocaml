(*
How locality works, mechanically
================================

`local` is scoped and stack-safe, `global` (the default) may escape. The 
submoding relation is `global ⊑ local`: a `global` value can be used anywhere a
`local` value is expected. The reverse is not true; passing a `local` value
where a `global` is required is a type error. A function that takes a `local`
parameter only promises to use the value within its scope; you can always hand
it a `global` value too.

You write the mode after an `@` symbol:
*)

let use_locally (r @ local) = !r + 1
(*=> val use_locally : int ref @ local -> int = <fun> *)

(* 
The body returns an `int`, which the caller gets back at the default `global`
mode (`int` mode-crosses the locality axis).

You can hand this function an ordinary heap-allocated ref:
*)
let test_use_locally () =
  let r = ref 41 in
  use_locally r
(*=> val test_use_locally : unit -> int = <fun> *)

(* 
Every `global` value satisfies a `@ local` parameter, because a `global` value
can always be used in a context that merely promises not to let it escape. The
reverse fails: a `local` value cannot be passed where `global` is required.
*)

let use_globally r = !r + 1
(*=> val use_globally : int ref -> int = <fun> *)

let test_use_globally () =
  let r : int ref @ local = ref 41 in
  use_globally r
(*=> Error: This value is local but is expected to be global. *)
