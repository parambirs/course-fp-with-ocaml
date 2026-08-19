(* 
Sometimes you want to bind a field to a *different* name. The syntax is
`{ field = local_name }`
*)
type user = { name : string; age : int; admin : bool }

let role { name = n; admin } = 
	if admin then n ^ " (admin)" else n
(*=> val role : user -> string = <fun> *)

let _ = role { name = "Alice"; age = 30; admin = true }
(*=> - : string = "Alice (admin)" *)

let _ = role { name = "Bob"; age = 25; admin = false }
(*=> - : string = "Bob" *)

(* 
`name = n` says "match the `name` field, and call it `n` locally." `admin` alone
uses the shorthand (sugar for `admin = admin`).

When you explicitly list one or more specific fields, ignoring the rest is
implicit (no `_` needed). Some codebases write `_` anyway to make the intent
more visible. Both styles are common.
*)
