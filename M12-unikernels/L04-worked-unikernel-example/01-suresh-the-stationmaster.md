Suresh the Stationmaster: a worked unikernel example
====================================================

The example is a unikernel we will call __Suresh the Stationmaster__: a small
"next-train" enquiry service invented for this course as a worked example. The
shape of the service is simple: an HTTP endpoint that, when you hit with `curl`,
returns a one-line text answer telling you when the next train departs and for
where. The point of the example is to see _exactly_ what files are involved when
you turn a plain OCaml file into a running unikernel.

The problem
-----------

You want a service that:
- Listens on TCP port 8080.
- Answers `GET /` with a single line of plain text.
- Is deployable as one self-contained artefact that you can start on any Linux+
  KVM host without installing libc, OpenSSL, Python, or anything else.
- Boots in a fraction of a second and uses a few megabytes of RAM.
- If it crashes, it just exits, and the host's deployment system starts a fresh
  one.

You can imagine this is the status endpoint behind a small "next train" board on
a station's website. It is small enough that a single OCaml file can hold the
application logic, but big enough that all the moving parts of a MirageOS build
are exercised.
