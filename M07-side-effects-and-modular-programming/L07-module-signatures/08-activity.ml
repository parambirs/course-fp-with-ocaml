(* 
Define a Logbook module that exposes only `log : string -> unit`, 
`count : unit -> int`, and `last : unit -> string option`. Hide the internal 
list ref so external code cannot read or mutate it directly.
*)

(* 
Define a sealed `Logbook` module: `log` appends a message, `count` returns how 
many have been logged, and `last` returns the most recent message (or `None`). 
The signature is written for you; fill in the implementation, keeping the list 
of entries hidden behind it.
*)

module type LOGBOOK = sig
  val log : string -> unit
  val count : unit -> int
  val last : unit -> string option
end

module Logbook : LOGBOOK = struct
  let entries = ref []

  let log e = entries := e :: !entries
  let count () = List.length !entries
  let last () = 
      match !entries with
      | [] -> None
      | e :: _ -> Some e
end

let () = Logbook.log "boot"
let () = Logbook.log "ready"

let _ = Logbook.count ()
(*=> - : int = 2 *)

let _ = Logbook.last ()
(*=> - : string option = Some "ready" *)

(* 
If you wanted to change the implementation later, say to keep the entries in a
`Buffer` or a `Dynarray`, or to cap the log at the last hundred messages, no
external code would notice. The signature is the contract; the rest is 
implementation detail.
*)
