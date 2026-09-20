(* 
Problem 2: a property for `gcd`

The greatest common divisor:
*)
let rec gcd a b = 
  if b = 0 then a else gcd b (a mod b)

(* 
Write `prop_gcd_divides gcd (a, b)` stating that `gcd a b` divides both `a` and 
`b` exactly. The checker uses strictly positive inputs, so you need not worry 
about zero or negatives.

Implement `prop_gcd_divides : (int -> int -> int) -> int * int -> bool`. Use the 
supplied `gcd` function; the checker also supplies faulty implementations that 
your property should reject.
*)
let prop_gcd_divides gcd (a, b) = 
  let res = gcd a b in
  a mod res = 0 && b mod res = 0
