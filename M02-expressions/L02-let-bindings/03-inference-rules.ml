(* 
Inference rules
---------------

"If you know that these sub-expressions have these types, _then_ the bigger
expression has this type"

	premise1	premise2	...		premise-n
	-----------------------------------------
					conclusion

An inference rule has premises above a horizontal bar and a conclusion below.
Read it as "if every premise holds, then the conclusion holds". The bar is
shorthand for "implies".

Example:
	
	e1 : int	e2 : int
	--------------------
		e1 + e2 : int

*)
