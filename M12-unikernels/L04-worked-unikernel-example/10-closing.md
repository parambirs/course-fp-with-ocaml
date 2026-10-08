Closing thoughts
================

The unikernel approach works for narrow, single-purpose network services. It is
not a replacement for the operating system on your laptop or for the kernel
running your database cluster's storage nodes. The trade-off pays off in 
long-running, single-purpose, security-sensitive network services.

Where to go from here
---------------------

If the unikernel idea caught you, the path is concrete: clone `mirage-skeleton`
and work through its `tutorial/` unikernels, then the documentation and blog at
[mirage.io](mirage.io). If you want to deploy one for real, [Robur](https://robur.coop/)
publishes both production unikernels and the operational tooling around them,
and their work is a good model of what professional MirageOS engineering looks
like.

For OCaml: [ocaml.org](https://ocaml.org/) is the hub for the manual, the package
ecosystem, and the books (including _Real World OCaml_, free online). The community
is welcoming and active in two places: the [discuss.ocaml.org](https://discuss.ocaml.org/)
forum for longer questions and announcements, and the OCaml Discord for live
chat. 

The high-performance extensions from Module 11 have their own home at 
[oxcaml.org](https://oxcaml.org/). And these course materials live at 
[fplaunchpad.org](https://fplaunchpad.org/), which is where to go for more
functional-programming teaching.
