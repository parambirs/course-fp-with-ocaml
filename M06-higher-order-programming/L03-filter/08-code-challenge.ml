(* 
We used `List.partition` above; now build it yourself. Write 

    partition : ('a -> bool) -> 'a list -> 'a list * 'a list 

that returns the elements satisfying the predicate and the elements failing it, 
as a pair of lists, each preserving the input order. Do not use `List.partition` 
or `List.filter`; recurse directly.
*)
let rec partition p xs =
  match xs with
  | [] -> [], []
  | h :: t -> 
      let (pass, fail) = partition p t in
      if (p h) then (h :: pass, fail) else (pass, h :: fail)
