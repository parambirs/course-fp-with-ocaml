(* 
Two bugs caught, and one that is not
------------------------------------
*)

module type Handle = sig
  type t
  val open_ : string -> t @ once
  val read : t @ once -> int -> string * t @ once
  val close : t @ once -> unit
end

module Handle : Handle = struct
  type t = { mutable buf : string; mutable pos : int }

  let open_ _path =
    { buf = ""; pos = 0 }

  let read t n =
    let avail = String.length t.buf - t.pos in
    let take = if n < avail then n else avail in
    let s = if take <= 0 then "" else String.sub t.buf t.pos take in
    t.pos <- t.pos + take;
    s, t

  let close _t = ()
end

(* 
Bug 1: double-close

The corresponding C bug is the canonical double-close: calling `fclose` twice,
or `unix_close` twice, on the same file descriptor. On Linux, the second call
may close some _other_ descriptor (because the kernel has reassigned the integer);
on Windows, behaviour varies. None of this can happen here: the program does not
compile.
*)
let double_close () =
  let t = Handle.open_ "data.txt" in
  Handle.close t;
  Handle.close t
(*=> 
48 |   Handle.close t
                    ^
Error: This value is used here,
       but it is defined as once and has already been used at:
File "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L03-linearity/06-bugs.ml", line 47, characters 15-16:
47 |   Handle.close t; *)

(* 
Bug 2: use-after-close
*)
let read_after_close () =
  let t = Handle.open_ "data.txt" in
  Handle.close t;
  let _s, _t' = Handle.read t 10 in
  ()
(*=> 
69 |   let _s, _t' = Handle.read t 10 in
                                 ^
Error: This value is used here,
       but it is defined as once and has already been used at:
File "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L03-linearity/06-bugs.ml", line 68, characters 15-16:
68 |   Handle.close t;
                    ^   *)

(* 
Bug 3: forgetting to close, NOT caught
*)
let leak () =
  let t = Handle.open_ "data.txt" in
  let _s, _t = Handle.read t 10 in
  ()

(* 
This one is the honest limit of the axis. The reason: `once` means _at most_ 
once, not _exactly_ once. The compiler guarantees a once-value is never used
twice; it does not demand that it be used at all. 

In the vocabulary of the type-systems literature, OxCaml's linearity axis is
_affine_ rather than strictly linear. The pragmatic reason for the softer rule:
exceptions and early exits routinely abandon values mid-scope, and a type system
that made every abandonment an error would fight ordinary OCaml control flow.

So the forgotten `close` stays what it was in vanilla OCaml: a silent resource
leak, best handled by runtime patterns (e.g. `fun_protect`, the `with_`-style
wrappers) or by a finaliser as a backstop. 
*)


