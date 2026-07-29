(* 
OCaml has two equality operators:

-- `=` is _structural_ equality: do the two values have the same _contents_? It
compares recursively and it is _polymorphic_: the one operator works on ints,
floats, strings, pairs, and most other data. Its negation is `<>`.

-- `==` is _physical_ equality: are the two values the _same object in memory_?
It's negation is `!=`.

The rule for beginners is simple: always write `=`. Physical equality only
matters in advanced code that cares about sharing and mutation; when you meet
`==` in the wild, read it as a deliberate, expert-level choice.
*)

(* 
The two operators can disagree:
*)
let p = (1, 2)
(*=> val p : int * int = (1, 2) *)

let q = (1, 2)
(*=> val q : int * int = (1, 2) *)

let _ = 
	p = q
(*=> - : bool = true *)	(* same contents *)

let _ = 
	p == q
(*=> - : bool = false *) (* two distinct objects in memory *)

let _ = 
	p == p
(*=> - : bool = true *) (* literally the same object *)

(* 
p and q are structurally equal but physically distinct.

The disagreement needs an _allocated_ value to show up. An `int` is stored
directly in the machine word, not behind a pointer, so two equal ints are the
same bits and `==` cannot tell them apart:
*)
let _ =
	1 == 1
(*=> - : bool = true *)

let _ = 
	'a' == 'a'
(*=> - : bool = true *)

(* 
Note: this looks similar to how `==` works in Java. It works on primitives but
fails on objects as they are allocated on heap.

So, always write `=` in OCaml. Similar to how we always use `equals()` in Java.
*)
