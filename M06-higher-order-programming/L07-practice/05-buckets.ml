(* 
Write a function

    buckets : ('a -> 'a -> bool) -> 'a list -> 'a list list

that partitions a list into equivalence classes. `buckets equiv lst` returns a 
list of lists, where each sublist contains mutually equivalent elements (the 
supplied `equiv` returns true between them). For example,

    buckets (=) [1; 2; 3; 4] = [[1]; [2]; [3]; [4]]
    buckets (=) [1; 2; 3; 4; 2; 3; 4; 3; 4]
      = [[1]; [2; 2]; [3; 3; 3]; [4; 4; 4]]
    buckets (fun x y -> x mod 3 = y mod 3) [1; 2; 3; 4; 5; 6]
      = [[1; 4]; [2; 5]; [3; 6]]

The order of buckets in the output must reflect the order in which the first 
element of each bucket appeared in the input. The order of elements _within_ a 
bucket must reflect the order in which they appeared in the input.

Assume `equiv` is reflexive, symmetric, and transitive (a proper equivalence 
relation). Just use lists; do not reach for sets or hash tables.
*)
let buckets p l =
  let rec insert buckets x =
    match buckets with 
    | [] -> [ [ x ] ]
    | (y :: _) as matched :: remaining when p x y = true -> (matched @ [x]) :: remaining
    | r :: remaining -> r :: (insert remaining x)
  in
  List.fold_left (fun acc x -> insert acc x) [] l


let _ = buckets (=) [1; 2; 3; 4]
(*=> - : int list list = [[1]; [2]; [3]; [4]] *)

let _ = buckets (=) [1; 2; 3; 4; 2; 3; 4; 3; 4]
(*=> - : int list list = [[1]; [2; 2]; [3; 3; 3]; [4; 4; 4]] *)

let _ = buckets (fun x y -> x mod 3 = y mod 3) [1; 2; 3; 4; 5; 6]
(* - : int list list = [[1; 4]; [2; 5]; [3; 6]] *)

(* reference solution *)
let buckets p l =
  let rec insert x = function
    | [] -> [ [ x ] ]
    | (y :: _ as matched) :: remaining when p x y -> (matched @ [x]) :: remaining
    | r :: remaining -> r :: (insert x remaining)
  in
  List.fold_left (fun acc x -> insert x acc) [] l
  