(* 
Mutual recursion: two functions calling each other
*)
let rec is_even n = if n = 0 then true else is_odd (n - 1)
and is_odd n = if n = 0 then false else is_even (n - 1)
(*=>
val is_even : int -> bool = <fun>
val is_odd : int -> bool = <fun>
*)

let _ = is_even 10
(*=> - : bool = true *)

let _ = is_odd 10
(*=> - : bool = false *)

(* 
The `and` keyword joins multiple recursive definitions into a single declaration. 
All the names introduced by the joined declaration are visible inside _all_ the
bodies. There is no limit to how many functions can be joined. Two is by far the
most common; three or four show up in parsers and tree walkers; more than that is
unusual.
*)

(* 
Mutual recursion can be local too. Just as a single recursive function can be
local with `let rec ... in`, a set of mutually recursive functions can be local
with `let rec ... and ... in`.
*)
let demo () =
	let rec ping n = if n = 0 then "done" else pong (n - 1)
	and pong n = ping n in
	ping 5
(*=> val demo : unit -> string = <fun> *)

let _ = demo ()
(*=> - : string = "done" *)
