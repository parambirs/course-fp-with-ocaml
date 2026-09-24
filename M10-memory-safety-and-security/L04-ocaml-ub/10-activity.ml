(* 
Implement `save_and_restore_ref : 'a ref -> (unit -> 'b) -> 'b` that snapshots 
`r`, calls `f ()`, and unconditionally restores the snapshot to `r` before 
returning, whether `f` returned or raised. Use the `fun_protect` combinator from 
earlier in this lecture.
*)

let fun_protect finally work =
  match work () with
  | x ->
      finally ();
      x
  | exception e ->
      finally ();
      raise e

let save_and_restore_ref r f = 
  let saved = !r in
  fun_protect (fun () -> r := saved ) f
