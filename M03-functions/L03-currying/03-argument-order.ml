(* 
Argument order matters. The first argument is the easiest to partial-apply.
When you design a function with multiple arguments, the _order_ of the arguments
matters for how it will feel to use.
*)
let divide x y = x / y
(*=> val divide : int -> int -> int = <fun> *)

let half x = divide x 2
(*=> val half : int -> int = <fun> *)

(* 
When you write a function `f a b c`, ask: which of these arguments is the most
likely to be held fixed while the otherw vary? That argument should go _first_.
The most "configuration-like" parameter goes leftmost; the most "data-like"
parameter goes rightmost. `List.map` follows this exactly: the function 
(configuration, often a constant) comes first; the list (data, varying) comes
last. So does `List.filter`, `List.fold_left`, `List.iter`, etc.

Do not panic about argument order on functions you will only ever fully apply.
The order only matters when you want to partial-apply.
*)
