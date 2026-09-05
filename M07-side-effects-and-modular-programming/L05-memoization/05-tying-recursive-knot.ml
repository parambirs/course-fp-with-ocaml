let memo f =
  let cache = Hashtbl.create 16 in
  fun x ->
    match Hashtbl.find_opt cache x with
    | Some y -> y
    | None ->
        let y = f x in
        Hashtbl.add cache x y;
        y

(* 
Tying the recursive knot
------------------------

We want a function `f` such that `f n = fib_open f n`, but where every call to
`f` first checks the cache. We build it in three steps:

1. Create a `ref` holding a _dummy_ function. We will fill in the real one in 
   step 3.
2. Define the memoized function. When it needs to recurse, it reads from the ref
   and calls _that_. Inside the body, the ref does not yet hold the real function;
   that is fine, because the read happens _when the function is called_, not
   when it is defined.
3. Update the ref to point at the memoized function we just built.
*)
let memo_rec f_open =
  let dummy _ = assert false in (* never actually called *)
  let self_ref = ref dummy in
  let f_memo = memo (fun x -> f_open !self_ref x) in
  self_ref := f_memo;
  f_memo
(*=> val memo_rec : (('a -> 'b) -> 'a -> 'b) -> 'a -> 'b = <fun> *)

(* 
Reading it carefully:
- `dummy` is a placeholder that crashes if called; `self_ref` starts pointing at
  it. By the time anything actually calls through the ref, we will have replaced
  it.
- `f_memo` is `memo` applied to a function that takes `x`, looks up the current
  value of `self_ref`, and calls `f_open` with that as the recursive function.
  The `!self_ref` dereference happens _at call time_, by which point the ref has
  been updated.
- The last step writes `f_memo` itself into the ref. Now `!self_ref` returns the
  memoized function, and the open recursion in `f_open` becomes a recursion 
  through the cache.

The `ref` is being used to tie a recursive knot between two definitions that
cannot be written with plain `let rec` (because `memo` does not have the right
shape for `let rec` to recurse through it).

Two things to keep straight:
1. Open recursion is a rewrite - Instead of `fib` calling itself by name, it 
   takes its own recursive call as a parameter (`self`). This is a mechanical 
   edit.
2. The ref is the trick - The ref lets us refer to the final function from inside
   the function's body, after the fact.
*)
