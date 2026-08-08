(* 
The fix is to rewrite the function so that the recursive call has _nothing left
to do after it returns_. Such a call is in _tail position_.

The crisp definition: a function call is in tail position if its value is the
immediate result of the enclosing function, with no further computation between
the call returning and the function returning.
*)
let rec f n = if n = 0 then 0 else f (n - 1)		(* tail call *)
let rec g n = if n = 0 then 0 else 1 + g (n - 1)	(* NOT tail call *)

(* 
A useful mental test: replace the recursive call with a placeholder (say, the
literal `42`) and look at what would happen. 
- In `f`, the function returns `42` directly. The call is in tail position. 
- In `g`, the function would compute `1 + 42 = 43` and return that. There is 
	computation after the call. The call is not in tail position.
*)

(* 
Tail Call Optimization
----------------------
The compiler can recognize tail calls. When it does, it generates code that
_reuses_ the current stack frame for the call, instead of allocating a new one.
The old frame's contents (parameters, return address) are overwritten with the
new call's contents; control transfers to the callee without growing the stack.

This optimisation is what makes recursion in functional languages competitive
with iteration. With it, a tail-recursive function runs in constant stack space,
the same as a `for` loop.

This optimisation is enabled by the OCaml compiler automatically. 
*)
