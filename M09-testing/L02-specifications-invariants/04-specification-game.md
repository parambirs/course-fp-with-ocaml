The specification game
======================

How do you know whether a spec you wrote is any good? CS3110 teaches a game for
this, played between a _specifier_ and a _devious implementer_. The implementer's
goal is to satisfy the letter of the spec while being as unhelpful as possible.
Every move the implementer makes exposes a hole; the specifier patches the hole;
repeat.

For an example, take the deduplication function:

Spec                                                Devious move
----                                                ------------
"returns a list"                                    let dedup _ = []
"returns a list containing no duplicates"           [] still qualifies
"returns a list containing exactly the distinct     reversed order
 elements of [xs], each exactly once."          

Final: "distinct elements of `xs`, in order of first occurrence. Example: 
`dedup [2; 1; 2; 3] = [2; 1; 3]`."

- Every devious move is a **hole in the spec**, found before a real bug finds it.
- But not every freedom is a hole:
    - unspecified order can be a _deliberate_ generality,
    - it lets the implementer pick the fastest strategy

In the 3rd pass of the game, the devious implementer returns the right elements
in a strange _order_, say reversed, or sorted. Is that a bug? The spec does not
say. Here the game teaches its subtlest lesson: this is a _choice_, not 
automatically a hole. 

If the specifier does not care about order, leaving it open is good practice; it
keeps the spec _sufficiently general_ and lets the implementer pick the fastest
strategy (sorting, hashing). If the client needs first-occurrence order, the
specifier must say so.

A good specification balances two pressures: _sufficiently restrictive_, so
useless implementations are ruled out, and _sufficiently general_, so useful
ones are not.
