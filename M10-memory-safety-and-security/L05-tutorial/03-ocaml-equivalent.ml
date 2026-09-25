(* 
The OCaml equivalent: bug class impossible
------------------------------------------

Now the same handler in OCaml, using `Bytes` (the safe-fragment equivalent of a
C `unsigned char *`):
*)
let handle_heartbeat (record : bytes) : bytes =
  let hbtype = Bytes.get record 0 in
  let payload_len =
    (Char.code (Bytes.get record 1) lsl 8)
    lor Char.code (Bytes.get record 2)
  in
  let payload = Bytes.sub record 3 payload_len in
  let response = Bytes.create (3 + payload_len + 16) in
  Bytes.set response 0 hbtype;
  Bytes.set response 1 (Char.chr (payload_len lsr 8));
  Bytes.set response 2 (Char.chr (payload_len land 0xff));
  Bytes.blit payload 0 response 3 payload_len;
  response

(* 
So what happens when `payload_len = 65535` but the record is 4 bytes long? 
`Bytes.sub` raises `Invalid_argument` if `pos` and `len` do not designate a
valid range. The bounds check is _part of the API_, not optional. The function
refuses at the call site, before any out-of-bounds byte is touched.

The C code needed a programmer to _remember_ a length check; the OCaml code
needs a programmer to _opt out_ of one, and there is no opt-out in the safe
fragment.
*)

(* a 4-byte record claiming a 65535-byte payload *)
let record = Bytes.of_string "\001\255\255A"
let _ = handle_heartbeat record
(*=> Exception: Invalid_argument "String.sub / Bytes.sub". *)
