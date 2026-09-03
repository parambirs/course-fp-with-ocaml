(* 
Counting characters - suppose you want to count how many times each character
appears in a string. You make an array of length 256, indexed by character
code, mutate it as you scan the string.
*)
let count_chars s =
  let counts = Array.make 256 0 in
  String.iter
    (fun c -> 
      counts.(Char.code c) <- counts.(Char.code c) + 1) 
    s;
  counts
(*=> val count_chars : string -> int array = <fun> *)


let _ =
  let c = count_chars "hello" in
  (c.(Char.code 'l'), c.(Char.code 'o'))
(*=> - : int * int = (2, 1) *)

let c = count_chars "hello"
(* 
val c : int array =
  [|0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 1; 0; 0; 1; 0; 0; 0; 2; 0; 0; 1; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0;
    0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0; 0|] *)

let _ = c.(Char.code 'l')
(*=> - : int = 2 *)

let _ = c.(Char.code 'o')
(*=> - : int = 1 *)

(* 
Could you do this without mutation? Yes: walk the string with a fold, building
up a 256-tuple or a `Map`, returning a new structure at each step. It would be
much slower and much longer to read. This is exactly the case where mutation
is the right tool.
*)
