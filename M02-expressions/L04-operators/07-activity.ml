(* 
Write `in_range : int -> int -> int -> bool` that returns `true` exactly when `x` 
lies in the closed interval `[lo, hi]`. Use the `&&`-idiom this lecture introduced. 
Argument order: `in_range` `lo` `hi` `x`.
*)
let in_range lo hi x = lo <= x && x <= hi
