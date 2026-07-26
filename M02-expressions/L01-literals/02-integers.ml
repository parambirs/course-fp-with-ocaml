(*
OCaml's `int` is a _machine integer_: a fixed-width signed integer that fits in
a single register on whatever CPU you are running. On the 64-bit machines that
essentially every developer has today, that register is 64-bits wide. On these
machines OCaml's `int` is 63 bits wide, with a range of about -4.6x10^18 to
4.6x10^18.

Note: OCaml's `int` is Java's `long` (minus 1 bit)

What about the missing bit? OCaml needs a way, at runtime, to tell an immediate
integer apart from a pointer to a heap-allocated object. The trick OCaml uses is
to set the low bit of every immediate integer to 1, and arrange the heap so that
every pointer is even (its low bit is 0). One bit-test then suffices to classify
any word in memory. That stolen low bit costs us one bit of integer range, but
it makes the GC fast and predictable, and it is part of why OCaml programs can
run within a small constant factor of equivalent C code.

If you really need a true 64-bit integer, the standard library has a separate
`Int64` module; for arbitrary-precision integers, there is the Zarith library.
*)

(*
OCaml lets you write integer literals in four bases. Base prefix is syntactic
only: same number under the hood.
*)

let dec = 255
(*=> val dec : int = 255 *)

let hex = 0xff
(*=> val hex : int = 255 *)

let oct = 0o377
(*=> val oct : int = 255 *)

let bin = 0b11111111
(*=> val bin : int = 255 *)

(* 
Underscores for readability: the _ is purely visual; the compiler ignores it. 
*)

let million = 1_000_000
(*=> val million : int = 1000000 *)

let mask = 0xff_ff_ff_ff
(*=> val mask : int = 4294967295 *)

(* 
The five integer operators that come built in are +, -, *, / and mod.
*)
let _ = 2 + 3
(*=> - : int = 5 *)

let _ = 10 - 4
(*=> - : int = 6 *)

let _ = 6 * 7
(*=> - : int = 42 *)

let _ = 17 / 5 		(* `/` does truncating integer division; remainder dropped *)
(*=> - : int = 3 *)

let _ = 17 mod 5 	(* `mod` gives the remainder *)
(*=> - : int = 2 *)
(* The identity `a = (a / b) * b + (a mod b)` holds for any positive a and b *)

(* 
For negative operands, OCaml truncates toward _zero_, not toward minus infinity.
*)
let _ = -17 / 5
(*=> - : int = -3 *)

(* 
The OCaml convention matches C and Java; the Python convention is mathematically
cleaner for some applications.
jshell> -17 / 5
$1 ==> -3

Python rounds towards minus infinity: gives -4. Be aware.
>>> -17//5
-4

The practical advice is: if you find yourself doing arithmetic on signed integers
near zero, write the answer out for a couple of inputs and check that you have
the convention you wanted.
*)

(* 
Integer overflow in OCaml is silent. `max_int + 1` does not raise an exception
or produce a runtime error; it wraps around, and the language _defines_ that
wrap-around as the result. This is a deliberate choice for performance. C is 
different in a way worth flagging: signed-integer overflow in C is _undefined
behaviour_, so the compiler may assume it never happens. If you are doing 
arithmetic where overflow might happen and would matter, the discipline is: use
a wider type (`Int64`) or check explicitly.
*)
