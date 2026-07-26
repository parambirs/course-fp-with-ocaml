(* 
OCaml's `float` is exactly IEEE 754 double precision: 64 bits, with 1 sign bit,
11 exponent bits, and 52 fraction bits. This is the same representation that C
calls `double`, that JavaScript uses for _all_ numbers, and that almost every
modern language uses for its default floating-point type. The range is roughly
-10^308 to 10^308, with about 15-17 significant decimal digits of precision.

Note: OCaml's `float` is Java's `double`.

A `float` literal must contain a decimal point. Without it, the compiler reads
the number as an `int`.
So `3.` and `3.0` and `3.14` are all floats; `3` is an integer.
*)

let pi = 3.14159
(*=> val pi : float = 3.14159 *)

let half = 0.5
(*=> val half : float = 0.5 *)

let e_neg = 2.71828e-1	(* scientific: 2.71828x10^(-1) *)
(*=> val e_neg : float = 0.271828 *)

let tau = 6.283185
(*=> val tau : float = 6.283185 *)

let bad : float = 3
(*=> Error: The constant 3 has type int but an expression was expected of type
         float *)

(* 
Scientific notation works as it does in every other language:
`2.17828e-1` is `2.71828x10^(-1)`, which is `0.271828`.

You can write the exponent with a sign (`e-1`, `e+5`) or without (`e10`).

The rule is that _either_ a decimal point _or_ an exponent suffix is enough to
mark a literal as `float`. So `1.0`, `1.0e10`, and `1e10` are all floats; only
`1` is an `int`. 

In practice, prefer the decimal point: it makes the code easier to read.
*)

(* 
OCaml's unique design choice:
The arithmetic operators on `float` are _different symbols_ from the ones on `int`.
The trailing dot is part of the operator name.
 *)
let _ = 1.0 +. 2.5
(*=> - : float = 3.5 *)

let _ = 10.0 -. 3.0
(*=> - : float = 7. *)

let _ = 4.0 *. 2.5
(*=> - : float = 10. *)

let _ = 9.0 /. 4.0
(*=> - : float = 2.25 *)

(* 
No implicit int/float promotion. Mixing types is a compile-time error:
*)
let _ = 1 + 2.0
(*=> Error: The constant 2.0 has type float but an expression was expected of type
         int *)

(* 
To add an int and a float, convert explicitly:
*)
let _ = float_of_int 1 +. 2.0
(*=> - : float = 3. *)

(* 
Why? Why not let `+` do the obvious thing depending on its operands, the way
Python and Java and JavaScript do?

The practical part is that _operator overloading_ is _expensive_. In C++, when
the compiler sees `a + b`, it has to search for an `operator+` that takes the types
of `a` and `b`. If several such operators are in scope, it has to apply overload
resolution rules to pick one. This makes both compilation slower and error
messages worse: a misplaced `+` can produce error messages that talk about 
candidate overloads in libraries the programmer has never heard of. Languages
with simpler type systems, like C and Java, get around this by _baking the overloads
into the compiler_: the compiler knows that `+` on two `int`s is one instruction,
on two `doubles` is a different one, and on a `String` and anything is yet another.
That is a workable design, but it means you cannot decide for yourself, in your own
code, what `+` means on a new type you have written. 

OCaml takes the opposite position: every operator has _one_ meaning, fixed in the
language, and that meaning is determined by the operator symbol alone, not by the
types of its operands.

The principled part is _reasoning_. When you read OCaml code and see `a + b`, you 
know, without checking anything else, that both `a` and `b` are integers, and
that the result is an integer add. When you see `a +. b`, you know both are
floats. 

OCaml repeatedly chooses _more syntax, less ambiguity_, and the dividend shows
up when you have to read someone else's code six months later.

The cost of this choice is that mixing numeric types requires an explicit
conversion. The function `float_of_int` turns an `int` into a `float`; `int_of_float`
does the reverse, truncating. The opposite-direction conversion is so common in
numerical code that the standard library also exposes them as `Float.of_int`
and `Float.to_int`, with friendlier names.
*)

(* 
Floating-point arithmetic is _approximate_. The number `0.1` cannot be represented
exactly in binary floating point; neither can `0.2`. So `0.1 +. 0.2` does not
give `0.3`; it gives `0.300000000000000044`. This is not a bug in OCaml; it is a
fundamental property of IEEE 754, and the same anomaly appears in Python, Java,
etc.

Because `int` arithmetic is exact, `+`, `-`, and `*` stay associative and 
distributive: you may reorder and regroup an expression with no `.` operators
without changing its value, and even the silent wrap-around preserves these laws,
since wrap-around is exact modular arithmetic. The float operators `+.` and `*.`
give up both laws, because each result is rounded and the rounding depends on
the grouping:
*)

(* Integers: regrouping is safe. *)
let _ = 1 + 2 + 3
(*=> - : int = 6 *)
let _ = 1 + (2 + 3)
(*=> - : int = 6 *)

(* Floats: each step rounds, so regrouping changes the answer. *)
let _ = 0.1 +. 0.2 +. 0.3
(*=> - : float = 0.600000000000000089 *)
let _ = 0.1 +. (0.2 +. 0.3)
(*=> - : float = 0.6 *)

(* Distributive breaks the same way. *)
let _ = 100. *. (0.1 +. 0.2)
(*=> - : float = 30.0000000000000036 *)
let _ = (100. *. 0.1) +. (100. *. 0.2)
(*=> - : float = 30. *)

(* 
This works similarly in Java:

jshell> 0.1 + 0.2 + 0.3
$1 ==> 0.6000000000000001

jshell> 0.1 + (0.2 + 0.3)
$2 ==> 0.6

jshell> 100.0 * (0.1 + 0.2)
$3 ==> 30.000000000000004

jshell> (100.0 * 0.1) + (100.0 * 0.2)
$4 ==> 30.0
*)
