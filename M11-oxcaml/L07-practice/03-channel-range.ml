type rgb = { r : float; g : float; b : float }

(* 
Problem 2: `channel_range`

To _return_ something built locally, you allocate it in the caller's region with 
`exclave_`. Complete

    channel_range : rgb @ local -> (float * float) @ local

which returns the pair `(smallest channel, largest channel)` of the colour, 
allocated `@ local` so it lives in the caller's region. Use `exclave_` on the 
tuple. The helpers `min3` and `max3` are provided.

Implement `channel_range`. Build the result tuple with `exclave_`.
*)
let min3 a b c = if a < b then (if a < c then a else c) else (if b < c then b else c)
let max3 a b c = if a > b then (if a > c then a else c) else (if b > c then b else c)

let channel_range (c @ local) : (float * float) @ local =
  exclave_ (min3 c.r c.g c.b, max3 c.r c.g c.b)
