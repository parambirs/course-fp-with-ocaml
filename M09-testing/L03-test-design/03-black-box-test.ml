(* 
longest streak implementation
*)
let longest_streak xs =
  let rec go prev run best = function
    | [] -> best
    | x :: rest -> 
        let run = if prev = Some x then run + 1 else 1 in
        go (Some x) run (max best run) rest
  in
  go None 0 0 xs

(* 
And the whole table, row by row, as assertions:
*)
let () =
  assert (longest_streak [] = 0);
  assert (longest_streak [ 5 ] = 1);
  assert (longest_streak [ 1; 2; 3 ] = 1);
  assert (longest_streak [ 7; 7; 7 ] = 3);
  assert (longest_streak [ 5; 5; 1; 2 ] = 2);
  assert (longest_streak [ 1; 2; 5; 5 ] = 2);
  assert (longest_streak [ 3; 3; 8; 8 ] = 2);
  assert (longest_streak [ 4; 1; 4; 1 ] = 1);
  print_endline "black-box suite passed"

(* 
A useful property of this suite: it survives a complete rewrite of 
`longest_streak`. The cases were derived from the contract, so any implementation
of the same contract should pass them, and the suite can even be written _before_
the implementation exists. Tests that depend only on the spec are the most
durable tests you will write.
*)
