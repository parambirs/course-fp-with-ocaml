The other rule of `exclave_`
============================

`exclave_` must sit in _tail position_ of the current region, and you can write
it at most once per region. If you stack `exclave_ (exclave_ e)`, the compiler
responds:

    Error: Exclave expression should only be in tail position of the current region.

A function has exactly one region. `exclave_` ends it and runs the body in the
parent's region; after that, there is no longer a region of _yours_ to end. 

Reaching a grandparent's region requires _your_ caller to itself be an exclave-
frame, so the chain composes through real function boundaries, not nested 
keywords.
