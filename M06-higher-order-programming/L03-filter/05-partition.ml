(* 
`partition`: keep both halves. Sometimes you want to keep the elements that
fail the predicate _as well_. You could call `filter p` and `filter (fun x -> not (p x))`
separately, but that walks the list twice. The standard library provides
`List.partition` to do both in one pass.
*)
let passed, failed =
  List.partition
    (fun n -> n >= 60)
    [ 85; 42; 73; 30; 95; 58 ]
(*=> 
val passed : int list = [85; 73; 95]
val failed : int list = [42; 30; 58] *)

(* 
Both lists preserve the original order. The type:

    val partition : ('a -> bool) -> 'a list -> 'a list * 'a list

Use `partition` whenever you would otherwise call `filter` twice on the same
list with complementary predicates: it is a single pass and makes the intent
obvious to a reader.
*)
