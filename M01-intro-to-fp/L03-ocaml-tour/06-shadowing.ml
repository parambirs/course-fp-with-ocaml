(* You can introduce a binding with a name that already exists in scope. The new
binding _shadows_ the old one for any subsequent references to that name, but
the old binding is still there (immutability!); you just cannot reach it by name
anymore. If earlier code captured it, that value is still alive, still `1`. *)

let x = 1
(*=> val x : int = 1 *)
let x = x + 1
(*=> val x : int = 2 *)
let y = x
(*=> val y : int = 2 *)

(* If, before the second `let x = x + 1`, you defined a function that _captured_
the first `x`, that function continues to see `x = 1` forever. The binding it
captured is unchanged; the _name_ `x` now points to something different, but the
original value is alive as long as the function holds it. This is one of the
consequences of immutability: captures are stable. *)

let x = 1
(*=> val x : int = 1 *)
let f y = x + y
(*=> val f : int -> int = <fun> *)
let _ = f 10
(*=> - : int = 11 *)
let x = x + 1
(*=> val x : int = 2 *)
let y = x
(*=> val y : int = 2 *)
let _ = f 10
(*=> - : int = 11 *)