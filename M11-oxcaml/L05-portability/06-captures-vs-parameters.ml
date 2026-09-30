(* 
Captures vs parameters
----------------------

Portability constrains _what a closure captures from its enclosing scope_. It 
does **not** force _parameters_ into any particular mode.

A `portable` function can still take a parameter at `@ uncontended` and mutate
it inside the body, because parameters are supplied fresh at each call. The
function itself does not capture them; the caller hands them in. This split
matters because parallel APIs hand callbacks an explicit token (a scheduler
handle, a slice, a parallel-context tag), and that token can carry whatever
mode the API specifies even though the callback is portable.
*)

let factorial_portable n =
  let a = ref 1 in
  let rec (loop @ portable) (a @ uncontended) i =
    if i > 0 then begin
      a := !a * i;
      loop a (i - 1)
    end
  in
  loop a n;
  !a
(*=> val factorial_portable : int -> int = <fun> *)

(* 
Here `loop` is portable: it captures nothing from outside. It accepts `a` as a
parameter at mode `@ uncontended` and mutates it freely; the caller (the outer
function) holds `a` with full rights and passes it in.

This split is the way to write portable callbacks that still need to read or
write to a mutable accumulator.
*)
