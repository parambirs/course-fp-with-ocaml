(* 
A send-once channel
-------------------

A representative variation of a "use exactly once" API: a _send-once_ channel,
the kind that some message-passing systems hand to one party for a single send
and then expire.
*)
module Send_once_channel : sig
  type 'a t
  val make : unit -> 'a t @ once
  val send : 'a t @ once -> 'a -> unit
end = struct
  type 'a t = unit
  let make () = ()
  let send _t x = ignore x (* in production: deliver the message *)
end

(* 
Sending twice is a type error, exactly as double-close was for the file handle.

A correct client looks like:
*)
let example () =
  let ch = Send_once_channel.make () in
  Send_once_channel.send ch "hello"

(* 
A bad client (sending twice) fails to type-check:
*)
let bad () =
  let ch = Send_once_channel.make () in
  Send_once_channel.send ch "hello";
  Send_once_channel.send ch "again"
(*=> 
34 |   Send_once_channel.send ch "again"
                              ^^
Error: This value is used here,
       but it is defined as once and has already been used at:
File "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L03-linearity/05-send-once-channel.ml", line 33, characters 25-27:
33 |   Send_once_channel.send ch "hello"; *)

(* 
The shape recurs: `commit` on a transaction, `consume` on a generator, `finalise`
on a builder, `release` on a lock. Each is a "once" protocol, and each fits the
same mode signature.
*)
