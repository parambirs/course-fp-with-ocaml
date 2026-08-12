(* 
Design a variant `http_response` for HTTP responses. Cover three shapes:

- A `Success` carrying the response `body : string`.
- A `Redirect` carrying the target `url : string`.
- An `Error` carrying a `code : int` and a `message : string`.

Then construct one example value of each constructor.
*)
type http_response =
	| Success of { body : string }
	| Redirect of { url : string }
	| Error of { code : int; message : string }

let s = Success { body = "ok" }
(*=> val s : http_response = Success {body = "ok"} *)

let r = Redirect { url = "localhost:9009" }
(*=> val r : http_response = Redirect {url = "localhost:9009"} *)

let e = Error { code = 401; message = "Unauthorized" }
(*=> val e : http_response = Error {code = 401; message = "Unauthorized"} *)
