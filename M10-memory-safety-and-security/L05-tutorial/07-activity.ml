(* 
Write `safe_sub : bytes -> int -> int -> bytes option` that returns 
`Some (Bytes.sub b pos len)` when `[pos, pos + len)` lies entirely inside `b`, 
and `None` otherwise. It must never raise, even for negative or past-the-end 
arguments. Let `n = Bytes.length b`. Check `pos >= 0`, `len >= 0`, and `pos <= n`, 
then compare `len <= n - pos`. Avoid adding `pos + len`: that sum can overflow.
*)
let safe_sub b pos len = 
  let n = Bytes.length b in
  if pos >= 0 && len >= 0 && pos <= n && len <= n - pos then 
    Some (Bytes.sub b pos len)
  else 
    None

(* reference solution *)
let safe_sub b pos len =
  let n = Bytes.length b in
  if pos < 0 || len < 0 || pos > n || len > n - pos then
    None
  else Some (Bytes.sub b pos len)

(* 
The check happens before `Bytes.sub`, and the caller sees `None` instead of
catching an exception. The handler can then be exhaustive:

    match safe_sub record 3 payload_len with
    | None -> close_connection ()
    | Some payload -> build_response payload

The malformed-request case is a pattern-match branch the type system forces you
to handle, not an exception waiting to be forgotten.
*)
