(* 
- Naive recursive functions crash on big inputs: stack overflow
	- Each call keeps a frame to finish work after the return.
- The fix: rewrite so the recursive call is the _last_ step.
	- The compiler then reuses the frame: constant stack space.

The technique has two names:
- Tail recursion refers to the shape of the recursive function
- Tail-call optimization (often abbreviated TCO) refers to what the compiler
does with such a function.

The two work together: you write your recursion in a particular form, and the
compiler turns that form into a constant-space loop. 

The cost to you is small: an extra parameter (the _accumulator_) and an inner
helper. The benefit is large: your recursive functions stop crashing on big
inputs and they run as fast as the equivalent `for` loop in C.
*)
let rec sum_up_to n =
	if n = 0 then 0 else n + sum_up_to (n - 1)
(*=> val sum_up_to : int -> int = <fun> *)

let _ = sum_up_to 1_000_000_000
(*=> Stack overflow during evaluation (looping recursion?). *)

(* 
The problem is that each call needs its own stack frame. To understand why each
call needs a frame, look at the body of the recursive case: `n + sum (n - 1)`.
After the recursive call returns, we still need to do an addition. To do that
addition, we have to remember `n` across the call. That memory has to live
somewhere; the standard place is the stack. Each frame is some tens of bytes.
*)
