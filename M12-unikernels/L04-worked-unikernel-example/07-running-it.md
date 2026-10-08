Running it: `solo5-hvt` on KVM
==============================

The image is not a Linux process. It is a guest VM. To run it on a Linux host
with KVM, you invoke the Solo5 tender:

```sh
$ solo5-hvt --net:service=tap0 -- dist/suresh.hvt \
      --ipv4=10.0.0.2/24 --ipv4-gateway=10.0.0.1
            |      ___|
  __|  _ \  |  _ \ __ \
\__ \ (   | | (   |  ) |
____/\___/ _|\___/____/
Solo5: Bindings version v0.10.1
Solo5: Memory map: 512 MB addressable:
Solo5:   reserved @ (0x0 - 0xfffff)
Solo5:       text @ (0x100000 - 0x4a3fff)
...
2026-06-13T06:13:32-00:00: [INFO] [tcpip-stack-direct]
   Dual TCP/IP stack assembled: ip=10.0.0.2/24
2026-06-13T06:13:32-00:00: [INFO] [application]
   suresh listening on TCP port 8080
```

The `--net:service=tap0` flag wires Suresh's virtual network to a `tap` interface
on the host, and the `--ipv4` arguments give it a static address (without them it
would try DHCP). KVM under the hood creates a fresh VM, maps the ELF, jumps to
its entry point, and Suresh is up. The VM itself starts in tens of milliseconds;
boot-to-listening on this host was about 0.1s, the rest being the network stack
coming up.

!(07-solo5-hvt-arch.png)

The picture above shows Suresh and Solo5 in their own VM, ordinary processes
alongside, the KVM module (`kvm.ko`) underneath.

Testing it
----------

From any machine that can reach the unikernel's IP, a plain `curl` exercises the
service:

```sh
$ curl http://10.0.0.2:8080/
Next train to Chennai Central: 14:20.
$ curl -w '%{time_total}\n' -o /dev/null -s http://10.0.0.2:8080/
0.000733
```
