(* 
Problem 2: rotate_left
----------------------

Write a function

    rotate_left : 'a array -> unit

that rotates an array one position to the left, _in place_: the element at index 
0 moves to the end, everything else shifts down one. For example, 
`[|1; 2; 3; 4|]` becomes `[|2; 3; 4; 1|]`. Arrays of length 0 or 1 are unchanged. 
The function returns unit; its effect is the mutation.
*)
let rotate_left a =
  if Array.(length a = 0 || length a = 1) then ()
  else
    let first = a.(0) in
    let len = Array.length a in
    for i = 0 to (len - 2) do
      a.(i) <- a.(i+1)
    done;
    a.(len - 1) <- first

let a = [|1; 2; 3; 4|]
let _ = rotate_left a; a
(*=> - : int array = [|2; 3; 4; 1|] *)

(* reference solution *)
let rotate_left a =
  let n = Array.length a in
  if n > 1 then begin
    let first = a.(0) in
    for i = 0 to n - 2 do
      a.(i) <- a.(i + 1)
    done;
    a.(n - 1) <- first
  end
