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

Attack 2: return the handle

Skip the `ref`; just return the handle as the callback's result:
*)

(* the result must be global, the handle is not. *)
let leaked = Handle.with_handle "f" (fun h -> h)
(*=> 
38 | let leaked = Handle.with_handle "f" (fun h -> h)
                                                   ^
Error: This value is "local" to the parent region but is expected to be "global". *)

(* 
The signature says `f : t @ local -> 'a` and a plain `'a` is a global result. A
local handle cannot be the result, so the callback cannot smuggle it out as its
return value. 

The same refusal catches the closure variant (returning `fun () -> Handle.read h 10`),
because the closure captures the local handle and becomes local itself.
*)
