(* 
Expression: a piece of syntax that the language evaluates to produce a value.
Value: an expression that does not need any further evaluation.

`5` is a value. `2 + 3` is not: it still has work to do.

Values form a _subset_ of expressions: every value is an expression, but not 
every expression is a value. 

Evaluation reduces an expression to a value (or fails).
*)

(* 
Literals
--------

The simplest expressions are the ones that are _already values_: they need no
evaluation at all. We call those _literals_. 

OCaml's primitive literal kinds are `int`, `float`, `bool`, `char`, `string`,
and `unit`.

int: 	e.g. 42, -7, 0 	(whole number, signed, 63-bit on 64-bit)
float:	e.g. 3.14, 2.0 	(IEEE-754 double precision)
bool:	true, false		(Boolean)
char:	'a', '\n'		(Single byte)
string:	"hello", ""		(Byte string)
unit:	()				(The single placeholder value)
*)
