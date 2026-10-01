(* 
Why is the callback `@ once`?
-----------------------------

Suppose it were not. The callback parameter would sit at the default `many`,
meaning "I may call this any number of times", and a `many` function may not
touch `once` values. The consequence: **you could not call any `@ once` function
in the body of the bracket**. Perfectly reasonable client code would be rejected.

To see it, here is `Handle_many`: exactly same signature, except the `@ once`
annotation on the callback has been dropped.
*)
module type Handle_many = sig
  type t
  val with_handle : string -> (t @ local -> 'a) -> 'a
  val read : t @ local -> int -> string
  val write : t @ local -> string -> unit
end

module Handle_many : Handle_many = struct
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
Now a dummy `unit -> unit` function carrying the `@ once` annotation. Calling it
inside `Handle_many`'s bracket is rejected:
*)

(* the many-callback may not touch a once value. *)
let () =
  let (dummy @ once) = fun () -> () in
  Handle_many.with_handle "f" (fun _h -> dummy ())
(*=> 
48 |   Handle_many.with_handle "f" (fun _h -> dummy ())
                                              ^^^^^
Error: The value "dummy" is "once"
       but is expected to be "many"
         because it is used inside the function at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L06-tutorial/07-why-callback-once.ml", line 48, characters 30-50
         which is expected to be "many". *)

(* 
So, the `@ once` annotation is the bracket telling the truth about itself: it
calls the callback at most one time, and saying so is what lets the body use
`once` values. The truth is what admits `once` values into the body.
*)
