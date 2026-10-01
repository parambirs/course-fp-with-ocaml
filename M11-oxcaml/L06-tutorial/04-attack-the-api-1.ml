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

Attack 1: stash the handle for later

Store the handle in a global `ref` during the callback, to use after the bracket
returns. In C, saving the `FILE *` in a global works, and is the root of every
use-after-close. Here:
*)

(* locality refuses to let the handle out. *)
let stash : Handle.t option ref = ref None

let () = Handle.with_handle "f" (fun h -> stash := Some h)
(*=> 
42 | let () = Handle.with_handle "f" (fun h -> stash := Some h)
                                                             ^
Error: This value is "local" to the parent region
       but is expected to be "global"
         because it is contained (via constructor "Some") in the value at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L06-tutorial/04-attack-the-api-1.ml", line 42, characters 51-57
         which is expected to be "global". *)
