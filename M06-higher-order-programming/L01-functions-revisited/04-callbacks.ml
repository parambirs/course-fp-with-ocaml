(* 
Outside of strictly functional programming, the most common form of higher-order
function in everyday code is the *callback*. A callback is a function you give to
another piece of code so that it can call you back later. GUIs, network code, and
event loops all work this way.
*)
let on_click handler =
	(* imagine a real GUI here *)
	handler "user clicked at (100, 200)"
(*=> val on_click : (string -> 'a) -> 'a = <fun> *)

let _ = on_click (fun msg -> "got event: " ^ msg)
(*=> - : string = "got event: user clicked at (100, 200)" *)

(* 
`on_click` does not know what should happen when the user clicks; that is the 
caller's problem. So it asks for a function, calls that function with the relevant
event data, and lets the caller decide. 

In Java prior to Java 8, this idiom required defining an interface (`OnClickListener`,
say), instantiating an anonymous class that implemented the interface, and passing
an instance fo `on_click`. Java 8 added lambdas precisely so that this would not
be so painful. In OCaml, no special machinery is needed: a function is a value,
you just pass it.
*)
