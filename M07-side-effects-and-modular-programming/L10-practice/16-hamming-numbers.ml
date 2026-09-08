(* 
Problem 16: merge, and the Hamming numbers
------------------------------------------

Write a function

    merge : int stream -> int stream -> int stream

that merges two _sorted, strictly increasing_ streams into one sorted stream, 
_dropping duplicates_ (a value in both streams appears once). With `merge` in 
hand, a famous stream falls out: the **Hamming numbers** (or 5-smooth numbers), 
the increasing sequence of positive integers whose only prime factors are 2, 3, 
and 5: `1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 16, ...`. The test below builds that 
stream as

    let rec hamming =
      Cons (1, fun () ->
        merge (map_s (fun x -> x * 2) hamming)
          (merge (map_s (fun x -> x * 3) hamming)
             (map_s (fun x -> x * 5) hamming)))

a stream defined in terms of itself: every Hamming number times 2, 3, or 5 is 
another Hamming number, merged back together.
*)

type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, t)) = t ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec map_s f s = Cons (f (hd s), fun () -> map_s f (tl s))

let rec merge s1 s2 = 
  let h1 = hd s1 and h2 = hd s2 in
  if h1 = h2 then
    Cons(h1, fun () -> merge (tl s1) (tl s2))
  else if h1 < h2 then
    Cons (h1, fun () -> merge (tl s1) s2)
  else
    Cons (h2, fun () -> merge s1 (tl s2))
