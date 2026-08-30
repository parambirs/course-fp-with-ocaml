(* 
Write a function

    running_sum : int list -> int list

that returns the list of prefix sums: each output element is the sum of all 
input elements up to and including that position. For example, 
    
    running_sum [1; 2; 3; 4] = [1; 3; 6; 10].

This is a _scan_ (sometimes `scanl`): like a fold, but it keeps every intermediate 
accumulator instead of only the final one.
*)

(* 
Implement `running_sum`. A `fold_left` carrying (`total`, `reversed output`) 
then a final `List.rev` is one clean way.
*)
let running_sum xs =
  let reverse_output = List.fold_left 
    (fun acc x ->
      match acc with
      | [] -> [x]
      | y :: _ -> x + y :: acc) 
    [] xs
  in
  List.rev reverse_output
(*=> val running_sum : int list -> int list = <fun> *)

let _ = running_sum [1; 2; 3; 4]
(*=> - : int list = [1; 3; 6; 10] *)

(* reference solution *)
let running_sum xs =
  List.rev
    (snd
       (List.fold_left
          (fun (total, acc) x -> let t = total + x in (t, t :: acc))
          (0, []) xs))
