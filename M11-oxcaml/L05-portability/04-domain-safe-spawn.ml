(* 
`Domain.Safe.spawn` requires `portable`:
*)
let spawn = Domain.Safe.spawn
(*=> val spawn : (unit -> 'a) @ once portable -> 'a Domain.t = <fun> *)

(* 
The argument is a thunk `unit -> 'a`, with _two_ mode annotations:
- `portable`: the thunk must be safe to hand to another domain
- `once`: the spawned thunk will be run at most one time

Vanilla OCaml has `Domain.spawn` without this annotation, which is why the
gensym race can compile today. OxCaml's `Domain.Safe.spawn` adds the portability
constraint.

Try to spawn the racy gensym, and the compiler stops you:
*)
let gensym =
  let count = ref 0 in
  fun prefix ->
    count := !count + 1;
    prefix ^ "_" ^ string_of_int !count

let _ = Domain.Safe.spawn (fun () -> gensym "x")
(*=> 
24 | let _ = Domain.Safe.spawn (fun () -> gensym "x")
                                          ^^^^^^
Error: The value "gensym" is "nonportable"
       but is expected to be "portable"
         because it is used inside the function at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L05-portability/04-domain-safe-spawn.ml", line 24, characters 26-48
         which is expected to be "portable". *)

(* 
`gensym` is nonportable, because it captures a `ref` it mutates; the closure
handed to `Domain.Safe.spawn` is expected to be portable; the constraint cannot
be satisfied.
*)
