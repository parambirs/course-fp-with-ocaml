(* 
e : t

read as "expression e has type t".

This is a _typing judgement_.

Examples:
- 5 : int
- 3.14 : float
- "hello" : string
- true : bool
- (let x = 5 in x + 5) : int

The compiler's job, when it type-checks your program, is to produce a judgement
like this for every expression in it.
*)
