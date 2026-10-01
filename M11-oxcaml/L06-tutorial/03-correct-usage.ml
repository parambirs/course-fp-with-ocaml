module type Handle = sig
  type t
  val with_handle : string -> (t @ local -> 'a) @ once -> 'a
  val read : t @ local -> int -> string
  val write : t @ local -> string -> unit
end

module Handle : Handle = struct
  type t = { mutable buf : Bytes.t; mutable pos : int }
  let open_ _path = print_endline "[open]";
    { buf = Bytes.create 0; pos = 0 }     (* prod: Unix.openfile *)
  let close _t = print_endline "[close]"  (* prod: Unix.close *)
  let with_handle path f =
    let t = open_ path in
    match f t with
    | result -> close t; result
    | exception e -> close t; raise e
  let read (t @ local) n =                (* prod: Unix.read *)
    let avail = Bytes.length t.buf - t.pos in
    let take = if n < avail then n else avail in
    let s = if take <= 0 then "" else Bytes.sub_string t.buf t.pos take in
    t.pos <- t.pos + take;
    s
  let write (t @ local) s =               (* prod: Unix.write *)
    t.buf <- Bytes.cat t.buf (Bytes.of_string s)
end

(* 
Correct usage
*)
let example () =
  Handle.with_handle "scratch.txt" (fun h ->
    Handle.write h "hello";
    Handle.read h 5)

let () = print_endline (example ())
(*=> 
[open]
[close]
hello *)

(* 
If the client's callback `raises`, the bracket still closes:
*)
let () =
  try Handle.with_handle "boom.txt" (fun _h -> failwith "boom")
  with Failure _ -> print_endline "caught"
(*=> 
[open]
[close]
caught *)

(* 
This is the first guarantee, delivered: open and close are paired on every path,
and no client code can unpair them. The forgotten-`close` leak is gone: there is
nothing to forget.
*)
