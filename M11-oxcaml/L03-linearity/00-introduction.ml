(* 
Here's the puzzle again. A closure captures a unique reference and frees it;
calling the closure twice would be double-free; and the compiler rejects the
program with an error that uniqueness can not explain. 
*)
module M : sig
  type 'a t
  val alloc : 'a -> 'a t @ unique
  val free : 'a t @ unique -> unit
end = struct
  type 'a t = { mutable value : 'a }
  let alloc x = { value = x }
  let free _t = ()
end

open M

let wat () =
  let t = alloc 42 in     (* t : int t @ unique *)
  let f () = free t in    (* closure captures t *)
  f ();
  f ()                    (* rejected, but on what grounds? *)

(* 
"Defined as _once_". That mode belongs to this lecture's axis: **linearity**.
Where the uniqueness axis tracked something about a value's **past** (has it
been aliased before now?), linearity tracks something about a value's **future**:
how many more times may it be used?

They sound similar but are different. A value can have no aliases right now
(unique) and still be used many times in the future. A value can be used only
once in the future (linear) even if it has been aliased in the past.

For a _resource_ like a file handle, linearity is often the natural axis. The
protocol for a file is:
1. Open the file. Get a handle.
2. Read from the handle some number of times.
3. Close the handle.
4. Do not use the handle again.

What the language needs to enforce is step 4 (use no further), not "the handle
has no other references" (which it may, depending on the program). Linearity is
the axis that says "after this use, there are no more".
*)
