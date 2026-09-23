let counter = ref 0

let bump () =
  for _ = 1 to 1_000_000 do
    incr counter
  done

let () =
  let d1 = Domain.spawn bump in
  let d2 = Domain.spawn bump in
  Domain.join d1; Domain.join d2;
  Printf.printf "expected 2000000, got %d\n" !counter

(*=>
> ocaml 032-counter-race.ml 
expected 2000000, got 1019277

> ocaml 032-counter-race.ml
expected 2000000, got 1079876 *)
