(* 
Write a function

    range : int -> int -> int list

such that `range num1 num2` returns the ordered list of all integers from `num1` 
to `num2` inclusive. For example, `range 2 5 = [2; 3; 4; 5]` and `range 7 7 = [7]`. 
If `num2 < num1`, call `failwith "Incorrect range"`.
*)
let rec range num1 num2 =
  if num2 < num1 then failwith "Incorrect range"
  else begin
    if num1 = num2 then [ num2 ]
    else num1 :: range (num1 + 1) num2
  end
(*=> val range : int -> int -> int list = <fun> *)

(* reference solution *)
let rec range num1 num2 =
  if num2 < num1 then failwith "Incorrect range"
  else if num1 = num2 then [ num2 ]
  else num1 :: range (num1 + 1) num2
