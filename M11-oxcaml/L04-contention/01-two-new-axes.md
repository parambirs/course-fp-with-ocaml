Two new axes
============

For data-race freedom, OxCaml adds two mode axes. They are designed as a pair:
- __Contention__ tracks whether a value is being accessed by more than one
  domain. Its modes are `uncontended` (the default) `⊑ shared ⊑ contended`:
  `shared` is shared for reads only, and `contended` is shared with at least one
  writer somewhere.
- __Portability__ tracks whether a value (usually a function) can _cross_ a
  domain boundary. Its modes are `portable ⊑ nonportable` (the default). 

The division of labour: portability decides what may reach another domain;
contention decides what any domain may do with a value once it is reachable.

