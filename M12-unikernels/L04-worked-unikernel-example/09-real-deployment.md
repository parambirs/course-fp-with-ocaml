What a "real" deployment would add
==================================

A production deployment would add several things, each of which is its own
MirageOS library:
- __TLS__, so the service is reachable over HTTPS, not plain HTTP. Flip `~tls:false`
  to a `~tls:true` configuration in `config.ml`, ship a certificate and key as
  `mirage-kv` read-only key-value stores, and the build pulls in `ocaml-tls`.
- __Persistent storage__, if Suresh needs to remember anything across restarts.
  `mirage-block` (the Solo5 block device) plus a tiny on-disk format (or `irmin`,
  the MirageOS git-style store) covers this.
- __Observability:__ structured logs (via `Logs`), metrics (`metrics`), tracing.
- __Configuration:__ where Suresh currently has a hard-coded port and train time,
  a real service would read these from `mirage-runtime` boot arguments, set via
  the `solo5-hvt` command line.

None of these are conceptually different from what you would build into a Linux
service. The difference is that each one is an OCaml library linked into the same
single binary; there is no `/etc/suresh/suresh.conf` and no `suresh.service` unit
file.

And Suresh would not be deployed by hand. The unikernel ecosystem has an 
operations layer of its own: __albatross__ (Robur's deployment daemon, with its
mollymawk web UI) manages fleets of unikernels: starting, monitoring, streaming
consoles, collecting metrics. If your organisation lives in Kubernetes, __urunc__
runs `suresh.hvt` as if it were a container, behind the same `kubectl` you 
already use.