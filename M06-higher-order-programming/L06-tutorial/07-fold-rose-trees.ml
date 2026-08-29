(* 
A _rose tree_ in an n-ary tree: each node carries a value and a _list_ of 
children, instead of exactly two:
*)
type 'a rose = Rose of 'a * 'a rose list

(* 
A fold over a rose tree combines tree recursion with list recursion: visit this
node's value, then `List.fold_left` over the children, recursively folding each
one:
*)
let rec fold_rose f acc (Rose (v, children)) =
  let acc = f acc v in
  List.fold_left (fold_rose f) acc children
(*=> val fold_rose : ('a -> 'b -> 'a) -> 'a -> 'b rose -> 'a = <fun> *)

(* 
A small example: a threaded discussion. Each comment carries text (or here, a
label) and a list of direct replies; each reply is itself a comment that may
have its own replies.
*)
let thread =
  Rose
    ( "Original post",
      [
        Rose
          ( "Reply A",
            [
              Rose ("Reply A.1", []); Rose ("Reply A.2", []);
            ] );
        Rose ("Reply B", [ Rose ("Reply B.1", []) ]);
        Rose ("Reply C", []);
      ] )
(*=> val thread : string rose = ... *)

let _ = 
  fold_rose
    (fun acc s -> acc @ [ s ])
    []
    thread
(*=>
- : string list =
["Original post"; "Reply A"; "Reply A.1"; "Reply A.2"; "Reply B";
 "Reply B.1"; "Reply C"] *)

(* 
That is the pre-order walk of the discussion: each comment listed before its
replies, replies listed before their sub-replies. This is the order most
threaded forums use to render comments top-to-bottom on a page.
*)
