let counter = Atomic.make 0

let bump () =
  for _ = 1 to 1_000_000 do
    Atomic.incr counter
  done

let () =
  let d1 = Domain.spawn bump in
  let d2 = Domain.spawn bump in
  Domain.join d1; Domain.join d2;
  Printf.printf "expected 2000000, got %d\n" (Atomic.get counter)

(*=>
> ocaml 041-atomic-counter-race.ml
expected 2000000, got 2000000

> ocaml 041-atomic-counter-race.ml
expected 2000000, got 2000000 *)
