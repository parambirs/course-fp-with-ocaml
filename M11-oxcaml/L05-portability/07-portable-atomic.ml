(* 
The first working program: `Portable.Atomic`
--------------------------------------------

A gensym that two domains can share, with the compiler's blessing.

OxCaml ships `Portable.Atomic` (from the `portable` library), an atomic that
**crosses both the contention and portability axes**: since its operations
synchronise, it can be used freely where either mode is expected.

The stdlib `Atomic` predates the mode system, and its signatures carry none of
these annotations; in OxCaml code, reach for `Portable.Atomic`.

We wrap the counter and `gensym` in a small module:
*)
module Gen = struct
  open Portable
  let count = Atomic.make 0
  let gensym prefix =
    Atomic.incr count;
    prefix ^ "_" ^ string_of_int (Atomic.get count)
end
(*=> 
module Gen :
  sig
    val count : int Portable.Atomic.t @@ stateless nonportable
    val gensym : string -> string
  end @@ portable *)

let d = Domain.Safe.spawn (fun () -> Gen.gensym "y")
let s1 = Gen.gensym "x"
let s2 = Domain.join d
let () = Printf.printf "%s %s\n" s1 s2
(*=> x_2 y_1 *)

(* 
Two domains, a shared atomic counter, no race; the compiler verified all of that
before anything ran.

The toplevel reports `module Gen : sig ... end @@ portable`: mode inference
noticed that every value inside is portable and marked the whole module portable.
*)

(* 
Why the module wrap, instead of `let (gensym @ portable) = ...` at the top level?
A quirk of the toplevel: a bare `let` lands in the implicit toplevel module,
which itself sits at the default `nonportable` mode. When `Domain.Safe.spawn`
later reads `gensym` back out of that module, it sees a nonportable binding and
refuses, even though the closure was verified portable at its binding site. 
Wrapping in `module Gen` gives the closure a portable home.

In a real `.ml` file the whole compilation unit is a module that mode inference
can mark portable wholesale, so this wrapping is not necessary.
*)
