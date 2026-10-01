Module summary
==============

Five OxCaml mode axes:
- __Locality:__ tracks whether a value escapes its scope. Replaces the C 
  `return &x` bug. Lets you stack-allocate short-lived values safely, and walls
  a lent resource into its bracket.
- __Uniqueness:__ tracks whether a value has been aliased in the past. Gives
  modular reasoning from signatures alone, and lets ownership travel safely.
- __Linearity:__ tracks whether a value will be used again in the future. 
  Replaces use-after-close and double-close (and is honest about the leak: at
  most once, not exactly once). Provides the protocol vocabulary for resource
  APIs.
- __Contention:__ tracks whether a value is being shared across domains. 
  `Atomic.t` mode-crosses contention so it can be hammered on by many domains
  safely.
- __Portability:__ tracks whether a value can cross a domain boundary. Closures
  that mutate captured state are `nonportable`; `Domain.Safe.spawn` requires
  `portable`.

Five axes, eleven modes in all, each independent. The compiler checks all of 
them simultaneously. The cost is zero at runtime; the benefit is whole categories
of bugs becoming impossible. This is the two-sided promise: _control_ (stack
allocation and zero-allocation hot loops, from locality) and _safety_ (no
escapes, no use-after-free, no double-close, no data races), in one type system.

Axis          Default       Other mode(s)       Tracks        Replaces
----          -------       -------------       ------        --------
Locality      `global`      `local`             Escape        `return &x`
Uniqueness    `aliased`     `unique`            Past aliasing use-after-free, double-free
Linearity     `many`        `once`              Future use    use-after-close, double-close
Contention    `uncontended` `shared`,           Cross-domain  racy reads on shared mutable state 
                            `contended`         access        
Portability   `nonportable` `portable`          Cross-domain  shared `ref` racing 
                                                crossing   