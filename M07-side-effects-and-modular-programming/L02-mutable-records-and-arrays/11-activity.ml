(* 
Write `reverse_in_place : 'a array -> unit` that reverses an array in place. 
After calling it, the array's contents are reversed.
*)
let reverse_in_place a =
  for i = 0 to (Array.length a / 2) - 1 do
    let tmp = ref a.(i) in
    a.(i) <- a.(Array.length a - i - 1);
    a.(Array.length a - i - 1) <- !tmp
  done


let a = [| 1; 2; 3; 4; 5; 6; 7; 8; 9 |]
reverse_in_place a
let _ = a
(*=> - : int array = [|9; 8; 7; 6; 5; 4; 3; 2; 1|] *)

let a = [| 1; 2; 3; 4; 5; 6; 7; 8; 9; 10 |]
reverse_in_place a
let _ = a
(*=> - : int array = [|10; 9; 8; 7; 6; 5; 4; 3; 2; 1|] *)

let a = [||]
reverse_in_place a
let _ = a
(*=> - : 'a array = [||] *)

(* reference solution *)
let reverse_in_place a =
  let n = Array.length a in
  for i = 0 to (n / 2) - 1 do
    let j = n - 1 - i in
    let tmp = a.(i) in
    a.(i) <- a.(j);
    a.(j) <- tmp
  done

(* 
Destructive vs immutable

- The in-place version _loses_ the original ordering of `a`
- Immutable alternative: `Array.of_list (List.rev (Array.to_list a))
- Or simpler: keep the data as a list and use `List.rev` directly
*)
