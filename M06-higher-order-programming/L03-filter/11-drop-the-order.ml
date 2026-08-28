(* 
The `O(n^2)` cost above (for `unique`) buys us one specific property: the output
keeps the original _first-appearance_ order. If we relax that property and let
the output be sorted instead, we can do much better. The trick is to sort the
input first (`O(n log n))` and then walk it once, keeping the first of every
consecutive run:
*)
(* my version *)
let rec unique_sorted xs =
  match List.sort compare xs with
  | [] -> []
  | [x] -> [x]
  | x :: y :: ys -> 
      if (x = y) then x :: (unique_sorted ys)
      else x :: (unique_sorted (y :: ys))

(* course version *)
let unique_sorted xs =
  match List.sort compare xs with
  | [] -> []
  | y :: ys ->
      let rec go prev = function
      | [] -> [ prev ]
      | x :: rest ->
          if x = prev then go prev rest
          else prev :: go x rest
      in
      go y ys
(*=> val unique_sorted : 'a list -> 'a list = <fun> *)

(* 
`List.sort compare` is the stdlib's general-purpose sort (`O(n log n) worst case).

- Sort first (`O(n log n)`), then one linear sweep (`O(n)`)
- Total: `O(n log n)`, beating the `O(n^2)` order-preserving version
*)
