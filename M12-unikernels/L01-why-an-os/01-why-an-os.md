Why do we need an operating system?
===================================

If a language really delivers a great level of safety, could the OCaml runtime
be the runtime of a server, with no Linux underneath?

The answer is yes: that is exactly what MirageOS does. ("Unikernel" is the name
for the kind of artefact MirageOS produces: a single binary that contains the 
application _and_ the operating-system pieces it needs, bundles together as one
unit.)

The problem: a tiny app on a huge runtime
-----------------------------------------

- Your server: a few thousand lines of OCaml.
- Under it: an OS kernel of __millions of lines__.
- The kernel is most of what actually runs, not your code.
- Almost none of it is the thing you wrote.
- This module: can we ship only the parts we use?

What an operating system is for
-------------------------------

The job of an OS is very small to state: support running applications. 
Everything else in the OS exists because that job is much harder than it looks.

Two things make it hard. The first is _stability_: the OS is deployed long 
before any of the applications that will eventually run on it. The OS has to 
commit to a stable interface that future applications can target. The second is
_scalability across hardware_: the same OS has to work on a desktop today and on
a phone tomorrow, across a dozen CPU architectures, hundreds of network card
models, thousands of disk controllers. The OS cannot ask the application
developer to rewrite the application for each new hardware device. It has to
absorb that diversity behind a stable interface of its own.

The way OSes deliver on those two requirements is by providing an _abstraction
over the hardware_. The abstraction has two components:
1. __Drivers__ for different hardware devices. The OS knows how to talk to a
  particular brand of network card; the application does not. The OS exposes a
  uniform "network" API (sockets, in the case of POSIX), and the application
  uses that API regardless of which card is physically installed.
2. __Resource management:__ deciding who gets the CPU when, how much memory each
  process can use, who can read which files, which process owns which network
  connection. The OS arbitrates among competing programs for finite resources.

The picture is the classic hourglass: many applications above, many devices
below, the OS as the one layer both sides agree on.

  ┌─────────────┐   ┌─────────────┐   ┌─────────────┐ 
  │ application │   │ application │   │ application │ 
  └─────────────┘   └─────────────┘   └─────────────┘ 
          one stable interface (system calls)                                            
  ┌─────────────────────────────────────────────────┐ 
  │             Operating System                    │ 
  │   ┌──────────┐          ┌─────────────────────┐ │ 
  │   │ drivers  │          │ resource management │ │ 
  │   └──────────┘          └─────────────────────┘ │ 
  └─────────────────────────────────────────────────┘ 
                 one driver per device                       
  ┌─────────────────────────────────────────────────┐ 
  │                  Hardware                       │ 
  │                                                 │ 
  │   CPUs      Memory      NICs      Disks    ...  │ 
  │                                                 │ 
  └─────────────────────────────────────────────────┘ 

Both of these are deeply useful. Both come at a cost: every byte of driver code,
every line of scheduling logic, every bit of resource-arbitration policy, is 
code your application is running on top of even when the application itself is
tiny. Most of the runtime of a modern application is not the application; it is
the OS.

  