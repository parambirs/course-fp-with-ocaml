(* 
A server's reply is either a numeric status code or a timeout. Write 
`should_retry : reply -> bool` that returns `true` for `Code 502`, `Code 503`, 
or `Timeout`, and `false` for everything else. Use a single clause whose left 
side is an or-pattern; two of the three alternatives are nested literal patterns 
inside Code.
*)
type reply = Code of int | Timeout

let should_retry = function
	| Code (502 | 503) | Timeout -> true
	| _ -> false
(*=> val should_retry : reply -> bool = <fun> *)
