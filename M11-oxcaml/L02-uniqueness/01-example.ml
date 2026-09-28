module type Free_sig = sig
  type 'a t
  val free : 'a t @ unique -> unit
end

(* 
This signature says: `free` takes a `'a t` value at mode `unique`, and returns
`unit`. Hand `free` a reference that is the only one to its target, and `free`
will deallocate the target. After the call, the reference is _consumed_: the
compiler bookkeeps that the caller's binding no longer exists, and rejects any
further use.
*)
