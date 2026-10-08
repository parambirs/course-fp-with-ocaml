(* 
`config.ml`: the manifest
-------------------------

The other source file you write is the manifest, `config.ml`. It declares which
MirageOS libraries Suresh needs and how they wire into the application functor.
*)
open Mirage

let stack = generic_stackv4v6 default_network

let http_srv =
  cohttp_server (conduit_direct ~tls:false stack)

let main =
  main "Unikernel.Suresh"
    (http @-> job)

let () =
  register "suresh"
    [ main $ http_srv ]

(* 
What this file is telling the `mirage` build tood:

- "I need a generic IPv4/IPv6 network stack on top of the default network device."
- "Layer a plain HTTP server on top of that stack (no TLS for this minimal example)."
  That is `http_srv`, the concrete _implementation_.
- "The application functor is `Unikernel.Suresh`, and its _type_ is `http @-> job`:
  give it something satisfying the HTTP-server signature (`http` is the type 
  witness, not an implementation) and you get a runnable unikernel (`job`)."
- "Register the unikernel under the name `suresh`, plugging the concrete `http_srv`
  into the functor with `$`."

This is _not_ the application; it is the wiring diagram. The `mirage` tool will
read it, work out which packages need to be pulled in, and generate the boilerplate
that ties everything together.
*)
