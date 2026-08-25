(* 
`map` walks a list of values and applies one function to each. Flip the roles: 
write `apply_all : ('a -> 'b) list -> 'a -> 'b list` that walks a list of 
_functions_ and applies each one to a single value `x`, collecting the results 
in order. So `apply_all [f; g; h] x = [f x; g x; h x]`.
*)
let rec apply_all fs x =
	match fs with
	| [] -> []
	| f :: rest -> (f x) :: apply_all rest x
(*=> val apply_all : ('a -> 'b) list -> 'a -> 'b list = <fun> *)

let rec apply_all fs x =
	List.map (fun f -> f x) fs
(*=> val apply_all : ('a -> 'b) list -> 'a -> 'b list = <fun>	 *)