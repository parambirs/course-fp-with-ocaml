(* 
Part 1: locality (complete the code)

Throughout Part 1 we use a small colour record:
*)
type rgb = { r : float; g : float; b : float }

(* 
Problem 1: `brightness`

A `@ local` value cannot escape its region, but a plain `int` computed from one
can: `int` _mode-crosses_ locality. Complete

    brightness : rgb @ local -> int

so that it returns how many of the three channels exceed `0.5` (a number from 
`0` to `3`). The colour comes in `@ local`; the `int` you return is global, and 
`c` itself never leaves the function.
*)
let brightness (c @ local) : int =
  let b c = if c > 0.5 then 1 else 0 in
  b c.r + b c.g + b c.b

(* Reference solution *)
let brightness (c @ local) : int =
  (if c.r > 0.5 then 1 else 0)
  + (if c.g > 0.5 then 1 else 0)
  + (if c.b > 0.5 then 1 else 0)
