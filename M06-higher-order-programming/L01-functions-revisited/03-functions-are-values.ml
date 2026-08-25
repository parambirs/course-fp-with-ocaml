(* 
Functions are values: what that really means

Three things follow from "functions are values":

1. They have a type. `fun x -> x + 1` has type `int -> int`. 

2. They can be passed around. Anywhere you can put a value (an argument, a list
element, a record field, a tuple component), you can put a function. There is
no need for a special "function type" marker; the type system already covers it.

3. They can be created on the fly. `fun x -> x + n` is an *expression*: writing it
down produces a function value. You do not need a separate "compile" step. You
can compute a function inside another function and return the result.

This is what people mean by *first-class*. 
*)