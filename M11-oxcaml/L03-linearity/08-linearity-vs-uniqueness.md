Linearity vs uniqueness: why both?
==================================

The short answer: each axis captures something the other does not.

__Uniqueness gives modular reasoning.__ Compare two signatures for a deallocation
function:

```ocaml
module type Free_unique = sig
  type 'a t
  val free : 'a t @ unique -> unit
end
```

From this signature alone, you can conclude that calling `free` is safe. The
argument: the reference is unique; therefore no other live references to the 
resource exist; therefore freeing it cannot create a dangling reference. You
did not need `free`'s implementation, the rest of the library, or any call site.
The signature is the contract.

Now the linear-only version of the same API:

```ocaml
module type Free_once = sig
  type 'a t
  val free : 'a t @ once -> unit
end
```

This says "the binding you pass will not be used again after `free`". From the
signature alone, you cannot conclude that no aliases exist: `once` constrains
_this binding's future use_, not _aliasing_. To prove the API safe, you would
have to inspect every operation that produces a `'a t`, every operation that
consumes one, and the control flow of every client. That is _whole-API reasoning_.

The uniqueness axis orders `unique ⊑ aliased`, so an aliased value cannot flow
into a parameter that demands `unique`. The only way to call `Free_unique.free`
at all is to present a value the compiler has _proven_ has no other live
references. The demand is hard to satisfy, which is why satisfying it carries
information.

The linearity axis points the other way: `many ⊑ once` means _anything_ flows 
into a `once` parameter, freely aliased values included. The demand is trivially
satisfiable. The annotation's entire content is the forward-looking promise that
`free` will use its argument at most once. 

The double-free protection therefore cannot come from `free`'s signature. It
appears only when the _client's own binding_ is `once`, which is why every
producer in the API must hand the value out at `once`.

__Linearity gives use-once guarantees that survive aliasing.__ A `@ once` handle
may have aliases (someone earlier in the program might have copied it), but the
_binding the compiler is tracking_ will be used at most once. 

For some APIs, uniqueness is the right tool: anything resembling `free`, 
`destroy`, `drop` where the _resource_ is what is being finalised. For others,
linearity is the right tool: anything resembling a _protocol_ with a final step,
like `close` on a handle, `commit` on a transaction, `consume` on a generator.

And for some APIs, you want both. The file-handle module above is actually a
candidate for _both_ uniqueness and linearity: the handle should have no aliases
(uniqueness) _and_ be used at most once on each thread of execution (linearity).
The minimal version in this lecture is the linearity-only one.

## Uniqueness vs linearity: when to reach for each

Axis        Tracks          Best for
----        ------          --------
Uniqueness  Past aliasing   free-style APIs; modular reasoning
Linearity   Future uses     close-style protocols; sequence-of-ops

No aliasing vs no dropping
--------------------------

A complementary way to see the two axes. The classical substructural-types
literature distinguishes "no aliasing" (uniqueness) from "no dropping" 
(linearity) cleanly:

- A __unique__ value has _no other live references_: copying or aliasing it is
  forbidden. Discarding it is allowed (a unique handle that goes out of scope
  just disappears, like any other value).
- A __once__ value has _at most one further use_: using it twice is forbidden,
  discarding it is allowed. Aliasing it is _not_ prevented by linearity (a `once`
  value can have past aliases; what is restricted is _future_ use). Classical
  linear logic forbids the discard too; OxCaml's axis is the _affine_ variant.

Pick the axis by the invariant you need:
- Need "no other references right now" (so `free` is safe): reach for __uniqueness__.
- Need "this protocol step must not happen twice" (so a second `commit`, `close`,
  `consume` is rejected): reach for __linearity__. The step _happening at all_
  is not enforced; at-most-once has no opinion on zero uses.

                    Uniqueness  Linearity
                    ----------  ---------
Forbids aliasing?   Yes         No
Forbids dropping?   No          No (at most once)
Tracks              Past        Future
Best for            `free`      `close`
