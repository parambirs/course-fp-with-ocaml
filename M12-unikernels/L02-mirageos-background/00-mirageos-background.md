MirageOS Unikernel Background
=============================

This lecture covers three ideas, each old and respectable on its own, that
MirageOS combines into something new.

The first idea is the __library OS__: take the kernel apart and put it back
together as ordinary libraries that the application links, the same way it links
`libssl` or `libm`. 

The second is __virtualisation__: run that library OS as a guest on a hypervisor, 
which restores the protection the library OS gave up and takes the device drivers 
off its hands. 

The third is the __programming language__: with no hardware boundary left inside
the image, the language's safety guarantees are what keep one part of the image
from corrupting another.

The artifact these three ideas produce is called a __unikernel__: one application
plus exactly the OS libraries it needs, compiled and linked into a single
bootable image. 
