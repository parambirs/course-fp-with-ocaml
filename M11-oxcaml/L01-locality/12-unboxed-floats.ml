type point = { x : float; y : float }

(* 
Unboxed floats remove the allocation
------------------------------------

Unboxed floats, `float#` live in a register instead of a heap block. Rewrite
`distance` to return `float#` and the boxed result is gone, so the `[@zero_alloc]`
check passes. 

`Stdlib_upstream_compatible.Float_u` offers named operations (`add`, `sub`, 
`mul`, `sqrt`, ...) over `float#` rather than infix operators, so we wrap it in
a small module that adds infix `+.`, `-.`, `*.`, then `open` that inside the
function:
*)
module Float_u = struct
  open Stdlib_upstream_compatible.Float_u
  let of_float = of_float
  let to_float = to_float
  let sqrt = sqrt
  let ( +. ) = add
  let ( -. ) = sub
  let ( *. ) = mul
end

let[@zero_alloc] [@inline never] distance_u (a @ local) (b @ local) : float# =
  let open Float_u in
  let dx = of_float a.x -. of_float b.x in
  let dy = of_float a.y -. of_float b.y in
  sqrt (dx *. dx +. dy *. dy)

let _ =
  let a = { x = 0.0; y = 0.0 }
  and b = { x = 3.0; y = 4.0 } in
  Float_u.to_float (distance_u a b)

(* 
`float#` lives in a register, with no heap block to dangle. Unboxed numbers are
their own topic (the OxCaml documentation's _unboxed types_); the point here is
that boxed-versus-unboxed is a _separate_ axis from where a value lives.
*)
