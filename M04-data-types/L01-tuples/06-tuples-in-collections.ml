(* 
You will often see _lists of tuples_. Each tuple is a "row" in a small table.
*)
let pairs = [ (1, "one"); (2, "two"); (3, "three") ]
(*=> val pairs : (int * string) list = [(1, "one"); (2, "two"); (3, "three")] *)

(* 
The type of pairs is `(int * string) list`: a list of `int * string` pairs.
*)

(* 
A common pitfall
*)
let xs = [ 1, 2 ]
(*=> val xs : (int * int) list = [(1, 2)] *)

(* 
You might expected xs to be a list of two integers. It is actually a list of 
one element, that element being the pair `(1, 2)`. If you wanted a list of 
two integers, you need to use `;` instead of `,`:
*)
let xs = [ 1; 2 ]
(*=> val xs : int list = [1; 2] *)
