(* 
Operator precedence (tightest to loosest)
-----------------------------------------

Lvl	Operators			Notes
---	---------			-----
1 	.					record/module access
2	f x					function application
3	*, /, mod, *., /.	multiplicative
4	+, -, +., -.		additive
5	^, @				string/list concat
6	<, =, >, <=, >=, <>	comparisons
7	&&					logical and
8	|| 					logical or
9	,					tuple constructor
10	;					sequence

When in doubt, just parenthesize. Code is read far more often than it is 
written; spend the ten extra keystrokes.
*)
