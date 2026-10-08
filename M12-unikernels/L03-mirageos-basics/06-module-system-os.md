The module system is the OS
===========================

The `mirage` tool can draw the graph of modules it assembles, and for a real
unikernel that graph _is_ the operating system's architecture diagram. Every
box in the images below is an OCaml module; every arrow is a functor application;
the whole picture is computed by `mirage configure` from the manifest. This is
the module-system material (signatures, functors, sealing) doing literal OS
construction.

Take the mirage.io website, a full HTTPS server. Configured with 
`mirage configure -t unix --net=host`, the network is provided by the host's
sockets, and the assembled graph is already a real system: the unikernel functor
applied to certificate stores, key stores, a DNS client, happy-eyeballs 
connection logic, clocks, and a socket-backed TCP/IP stack:

!(061-mirage-io-host-functors)

Now change one flag: `--net=direct`. The _same_ `unikernel.ml`, re-wired against
MirageOS's own network stack instead of the host's sockets. The graph grows by
exactly the OS code that just entered the image: Ethernet, ARP, IPv4, ICMP, UDP,
TCP, all as functor applications:

!(062-mirage-io-direct-functors)

Zooming into the lower half of that graph shows the TCP/IP stack being assembled
module by module, down to the network interface:

!(063-mirage-io-direct-zoom)

In the modules material you sealed a two-list queue behind a signature and
parameterised code with a functor. Here the _entire operating system_ is built
the same way: `Tcpip_stack_direct.MakeV4V6` is a functor over an Ethernet
module, which is a functor over a network interface, and so on down to the 
device. Swapping the host's sockets for a from-scratch TCP/IP stack is not a 
port; it is a different functor application, chosen by one flag in the manifest.
