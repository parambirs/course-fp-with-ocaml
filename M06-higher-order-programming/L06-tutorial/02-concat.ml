(* 
`concat`: Flatten a list of lists into a single list. (Also called `flatten` in
some libraries)
*)
let concat xss =
  List.fold_right (fun xs acc -> xs @ acc) xss []   (* `@` is list-append *)
(*=> val concat : 'a list list -> 'a list = <fun> *)

let _ = concat [ [ 1; 2 ]; [ 3; 4; 5 ]; [ 6 ] ]
(*=> - : int list = [1; 2; 3; 4; 5; 6] *)

(* 
`fold_right` is `O(n)` in total length: each inner list is copied once.

`fold_left (fun acc xs -> acc @ xs)` preserves order but is quadratic in the
worst case because it repeatedly copies `acc`.

For very long inputs, `List.concat` from the standard library is more efficient.
*)
