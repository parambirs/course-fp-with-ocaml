A test checks code against what the code is _supposed to do_. Where is "supposed
to" written down? That written-down intent is called a _specification_. For
functions, a specification is a contract between inputs and outputs, and for 
data abstractions, the interesting intent is _internal_, an invariant the client
never sees but every operation must preserve.

# A contract between two parties

A specification is a contract between the _client_ of a piece of code and its
_implementer_. The client is whoever calls the function; the implementer is 
whoever wrote it. Often both are you, two weeks apart, which does not make the
contract less useful: the you of today remembers what the function promises, and
the you of two weeks from now will not.

The contract states two kinds of obligation. What the client must guarantee about
the inputs: these are _preconditions_. And what the implementer must guarantee
about the outputs, assuming preconditions are held: these are _postconditions_.

The payoff of writing the contract down is _blame assignment_. When something
goes wrong, the contract tells you whose bug it is. If the client passed an 
input that violates the precondition, the client is at fault, and no change to
the implementation is needed. If the precondition held and the output still
violates the postcondition, the implementation is at fault.

In OCaml, specifications conventionally live in documentation comments, 
`(** ... *)`, attached to declarations in a module signature. 
