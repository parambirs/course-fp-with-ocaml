# When not to use exceptions

**For predictable missing values**
E.g. "the key might be missing from the map". Use `option`.

**For "this can't happen" assertions**
If a code path is unreachable, write `assert false` or, better, restructure the
types so the unreachable case is genuinely impossible (a variant without that
constructor).

**For deeply nested control flow**
An exception raised three levels deep, caught at the top, can be hard to follow
when you read the code. Each `try` introduces a place where execution can jump;
a function with many `try`s scattered through it is hard to reason about.

The genuine sweet spot for exceptions: _unexpected, rare failures_ that callers
usually do not handle locally. Parse failures in a parser used inside a larger
pipeline, file-system errors that propagate to the top of a CLI, that kind of
thing. 

The convention here matches the convention in Python and Java: exceptions for
things that "should not normally happen".
