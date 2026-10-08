(* 
Retargeting in miniature
------------------------

Strip everything away and the trick under `mirage configure -t` is a single
functor application. First the ingredients: a signature for a platform service,
two implementations standing in for the host kernel's clock and the hypervisor's
clock, and an application functor that cannot tell which one it will be given.
*)
module type TIME = sig
  val now : unit -> string
end

module Unix_time : TIME = struct
  let now () = "12:00, host kernel clock"
end

module Solo5_time : TIME = struct
  let now () = "12:00, hypervisor clock"
end

module App (T : TIME) = struct
  let start () = print_endline ("hello at " ^ T.now())
end

(* 
The body of `App` is written once and never names an operating system; the
signature is all it can see. Now apply it twice:
*)
module Unix_app = App (Unix_time)
(* mirage configure -t unix *)

module Hvt_app = App (Solo5_time)
(* mirage configure -t hvt *)

let () = 
  Unix_app.start ();
  Hvt_app.start ()
(*=> 
hello at 12:00, host kernel clock
hello at 12:00, hypervisor clock *)

(* 
These two module bindings are the unikernel build in miniature: 
`mirage configure -t unix` makes the first choice when it generates the real
`main.ml`, `-t hvt` makes the second, and the same application functor is
reapplied. 
*)
