(* 
OCaml has separate arithmetic operators for `int` and `float`:

Operation		int						float
---------		---						-----
Add				a + b 					a +. b
Subtract		a - b 					a -. b
Multiply		a * b 					a *. b
Divide			a / b (truncating) 		a /. b
Remainder		a mod b					(Float.rem a b)
Power			(no built-in; x*x*x)	a ** b
Negate			-a						-. a
Absolute		abs a 					Float.abs a

Convert with `float_of_int` or `int_of_float`.
*)
