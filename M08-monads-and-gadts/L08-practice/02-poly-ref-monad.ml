(* 
Problem 2: `Poly_ref_monad`

Now lift the restriction that all cells hold the same type. The heap stores 
`Univ.t`, and each reference carries its own packer, so a cell of any type can 
be packed in and unpacked out.
*)
module type FHEAP = sig
  type ('k, 'v) t

  val empty_heap : ('k, 'v) t
  val set : ('k, 'v) t -> 'k -> 'v -> ('k, 'v) t
  val get : ('k, 'v) t -> 'k -> 'v option
end

module FHeap : FHEAP = struct
  type ('k, 'v) t = 'k -> 'v option

  let empty_heap = fun _ -> None
  let set h k v = fun k' -> if k' = k then Some v else h k'
  let get h k = h k
end

module type MONAD = sig
  type 'a t

  val return : 'a -> 'a t
  val ( let* ) : 'a t -> ('a -> 'b t) -> 'b t
end

module Univ : sig
  type t
  type 'a packer = {
    pack : 'a -> t;
    unpack : t -> 'a option;
  }

  val mk : unit -> 'a packer
end = struct
  type t = exn
  type 'a packer = {
    pack : 'a -> t;
    unpack : t -> 'a option;
  }

  let mk : type a. unit -> a packer =
   fun () ->
    let module M = struct
      exception E of a
    end in
    {
      pack = (fun x -> M.E x);
      unpack = (function M.E x -> Some x | _ -> None);
    }
end

(* 
`mk_ref` makes a fresh packer (`Univ.mk ()`), packs the value, and stores it; 
`!` unpacks; `:=` repacks.
*)
module type POLY_REF_MONAD = sig
  type 'a ref

  include MONAD

  val mk_ref : 'a -> 'a ref t
  val ( ! ) : 'a ref -> 'a t
  val ( := ) : 'a ref -> 'a -> unit t
  val run_state : 'a t -> 'a
end

module Poly_ref_monad : POLY_REF_MONAD = struct
  type 'a ref = int * 'a Univ.packer

  type 'a t =
    int * (int, Univ.t) FHeap.t ->
    int * (int, Univ.t) FHeap.t * 'a

  let return x = fun (c, h) -> (c, h, x)
  let ( let* ) m f = 
    fun s -> 
      let (c, h, a) = m s in (f a) (c, h)
  let mk_ref v = 
    fun (c, h) ->
      let p = Univ.mk () in 
      (c + 1, FHeap.set h c (p.Univ.pack v), (c, p))
  let ( ! ) (i, p) = 
    fun (c, h) ->
      (c, h, Option.get (p.Univ.unpack (Option.get (FHeap.get h i))))
  let ( := ) (i, p) v = 
    fun (c, h) -> 
      (c, FHeap.set h i (p.Univ.pack v), ())
  let run_state m = 
    let (_, _, a) = m (0, FHeap.empty_heap) in a
end

(* 
The only change from `Ref_monad` is that the reference carries a packer alongside 
its index, and the heap stores `Univ.t`. `mk_ref` mints a fresh packer; `!` and 
`:=` use it to move the value in and out of the universal type. Because each 
cell's packer is its own, the `unpack` always matches the pack that stored the value.
*)
