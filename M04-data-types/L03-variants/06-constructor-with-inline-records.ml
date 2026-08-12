(* 
When a constructor's payload has more than one or two components, the tuple form
(`Constructor of t1 * t2 * t3`) becomes unwieldy. For these cases, OCaml supports
_inline records_ as constructor payloads:
*)
type tcp_state =
	| Listening
	| Connecting of { peer : string }
	| Connected of { peer : string; bytes_sent : int }
	| Closed of { reason : string }

(* 
Constructing values with the field-name syntax:
*)
let s1 = Listening
(*=> val s1 : tcp_state = Listening *)

let s2 = Connecting { peer = "10.0.0.1" }
(*=> val s2 : tcp_state = Connecting {peer = "10.0.0.1"} *)

let s3 = Connected { peer = "10.0.0.1"; bytes_sent = 4096 }
(*=> val s3 : tcp_state = Connected {peer = "10.0.0.1"; bytes_sent = 4096} *)
