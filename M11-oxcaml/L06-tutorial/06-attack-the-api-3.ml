module type Handle = sig
  type t
  val with_handle : string -> (t @ local -> 'a) @ once -> 'a
  val read : t @ local -> int -> string
  val write : t @ local -> string -> unit
end

module Handle : Handle = struct
  type t = { mutable buf : Bytes.t; mutable pos : int }
  let open_ _path = print_endline "[open]";
    { buf = Bytes.create 0; pos = 0 }
  let close _t = print_endline "[close]"
  let with_handle path f =
    let t = open_ path in
    match f t with
    | result -> close t; result
    | exception e -> close t; raise e
  let read (t @ local) n =              
    let avail = Bytes.length t.buf - t.pos in
    let take = if n < avail then n else avail in
    let s = if take <= 0 then "" else Bytes.sub_string t.buf t.pos take in
    t.pos <- t.pos + take;
    s
  let write (t @ local) s =             
    t.buf <- Bytes.cat t.buf (Bytes.of_string s)
end

(* 
Attack the API
--------------

Attack 3: close it twice
*)

let () = Handle.with_handle "f" (fun h -> 
  ignore (Handle.read h 1);
  Handle.close h)
(*=> 
37 |   Handle.close h)
       ^^^^^^^^^^^^
Error: Unbound value "Handle.close" *)

(* 
There is no `close` in the signature, so there is no program text that closes
twice, or closes early and reads after. The C bug classes catalogued as 
CWE-1341 (double release) and CWE-416 (use after free) cannot be written in
this API.
*)
