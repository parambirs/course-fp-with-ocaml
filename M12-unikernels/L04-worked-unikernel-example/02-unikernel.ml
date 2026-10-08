(* 
`unikernel.ml`: the application
-------------------------------

The MirageOS unikernel is itself a _functor_ parameterised over the platform-
provided modules. For Suresh, the platform piece we care about is the network
stack: we ask for an HTTP server, and the build wiring will plug in the right
implementation for the chosen backend.
*)
module Suresh (Http : Cohttp_mirage.Server.S) = struct
  let next_train_text =
    "Next train to Chennai Central: 14:20."

  let handler _conn _req _body =
    Http.respond_string
      ~status:`OK
      ~body:next_train_text
      ()

  let start http =
    let port = 8080 in
    let server = Http.make ~callback:handler () in
    http (`TCP port) server
end

(* 
- The unikernel is a functor over `Cohttp_mirage.Server.S`. The HTTP server
  module is supplied by the build; the unikernel does not pick it.
- `handler` is a plain function with no global state. Every request is independent.
- `start` is the entry point. The generated `main.ml` (which you do not write)
  calls it once at boot. Its lowercase `http` argument _is_ the listen function
  the platform hands in: applying it to a port specification and a server
  configuration is what starts the service. (This is the shape the mirage-skeleton
  HTTP examples use.)
- There is no `main`, no `if __name__ == "__main__"`, no shell parsing of `argv`.
  The unikernel image _is_ the program.
*)
