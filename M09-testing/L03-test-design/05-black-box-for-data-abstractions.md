Black-box design for data abstractions
======================================

A data abstraction needs one more black-box idea, because its operations interact
through hidden state. Sort the operations into _producers_, which return values
of the abstract type (`Rational.make`, `add`, `div`), and _consumers_, which
take them (`add`, `div`, `equal`, `to_string`; note an operation can be both). 
A value reaching a consumer always came from some producer, and bugs hide in
the _pairing_: `to_string` may be fine on everything `make` produces and wrong
on what `div` produces (an un-normalised pair, say). One operation tested in
isolation never sees the bug.

So the black-box recipe for an abstraction: test every consumer on values from
every producer path that can reach it.
  - `equal` on two `make`s, on `make` vs `add`, on `div` results
  - `to_string` on `make`, on `add`, on `div` results
  - and the raises path: `div` by the zero rational
