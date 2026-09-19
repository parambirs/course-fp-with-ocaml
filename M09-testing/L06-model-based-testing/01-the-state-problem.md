The state problem
=================

Recipe for testing a pure function using PBT: generate a random input, run the
function, check a property of the ouput.

Now, let's say we have a stateful component, e.g. a queue of `int`s, with the
following interface:

    create  : unit -> queue
    enqueue : queue -> int -> unit
    dequeue : queue -> int option
    size    : queue -> int

What is the _input_ we generate? A single call to `enqueue` does not test much;
the interesting behaviour is in the _interaction_ between `enqueue` and `dequeue`
over a sequence of calls.

What is the _property_? It is: _the queue behaves the same as a much simpler,
obviously-correct implementation of the same interface_.

The PBT shape stays the same: generate a random "input" (now a _sequence of
operations_), run the function (now a _function sequence_), check a property (
now _observable equivalence_ with the reference at each step).

The recipe
----------

Model-based testing has a fixed structure:

1. __A representation of operations as data.__ Define a variant type `command`
  whose constructors mirror the public API of the data structure under test.
  `Enqueue of int`, `Dequeue`, `Size`.

2. __A generator for `command list`.__ Use QCheck combinators to produce random
  sequences of commands. Make sure the mix is interesting (e.g. enough `Dequeue`s
  that the queue sometimes drains empty, enough `Enqueue`s that it sometimes
  grows long).

3. __Two interpreters.__ A function `run_real : queue -> command -> observation`
  and `run_ref : model -> command -> observation`. Each takes the (possibly
  mutable) state, applies the command, and returns whatever the operation 
  observably produced (the result of `dequeue`, the new size, ...).

4. __A property.__ Given a `command list`, run it through both interpreters in
  lockstep; check that at every step, both produce the same observation. If any
  step diverges, the property fails and that sequence is the bug.

5. __A shrinker.__ Attach QCheck's list shrinker to the command list. When a 
  failing sequence is found, the shrinker tries to delete commands, simplify
  their arguments, and find the _smallest_ sequence that still diverges.
