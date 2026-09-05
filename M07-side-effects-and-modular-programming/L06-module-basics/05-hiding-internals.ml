(* 
Inside a module you can define helper functions and values that you do not
intend to be used from outside.
*)
module Counter = struct
  let n = ref 0
  let next () =
    incr n;
    !n
  let reset () = n := 0
end

let _ = Counter.next()
(*=> - : int = 1 *)

let _ = Counter.next()
(*=> - : int = 2 *)

let _ = !Counter.n  (* leaks: external code pokes at n *)
(*=> - : int = 2 *)

(* 
Without an interface, _every_ definition in the module is visible to the outside
world. The `n` ref is meant to be private state, used only by `next` and `reset`.
But callers can read it with `!Counter.n` and even _write_ to it with
`Counter.n := -100`.

The fix is to constrain the module with a _signature_: a type-level description
that lists exactly which names escape, with which types. Anything not in the
signature is invisible from the outside.
*)
