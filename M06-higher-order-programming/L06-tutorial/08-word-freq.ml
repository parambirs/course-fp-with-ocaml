(* 
word frequencies - we count how often each word appears in a piece of text. We
will return the answer as an *association list* (a list of pairs); in Module 7
we will see proper hash tables and balanced maps.
*)
let word_counts text =
  text |> String.lowercase_ascii
  |> String.split_on_char ' '
  |> List.filter (fun s -> s <> "")
  |> List.fold_left
      (fun counts w ->
        let n =
          match List.assoc_opt w counts with
          | Some n -> n
          | None -> 0
        in
        (w, n + 1) :: List.remove_assoc w counts)
      []
(*=> val word_counts : string -> (string * int) list = <fun> *)

let _ =
  word_counts
    "the quick brown fox jumps over the lazy dog the fox"
(*=> 
- : (string * int) list =
[("fox", 2); ("the", 3); ("dog", 1); ("lazy", 1); ("over", 1); ("jumps", 1);
 ("brown", 1); ("quick", 1)] *)

(* 
The trade-off is that this implementation is `O(n^2)` in the number of distinct
words (each `List.assoc` and `List.remove_assoc` is linear); the proper solution
(`O(n)`) uses `Map` or `Hashtbl` (Module 7).
*) 

(* 
Implementing `assoc_opt`
*)
let rec assoc_opt k = function
  | [] -> None
  | (k', v) :: rest ->
      if k = k' then Some v else assoc_opt k rest
(*=> val assoc_opt : 'a -> ('a * 'b) list -> 'b option = <fun> *)

let _ = assoc_opt "fox" [ ("the", 3); ("fox", 2) ]
(*=> - : int option = Some 2 *)