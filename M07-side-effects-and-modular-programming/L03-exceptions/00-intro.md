Some functions have no answer: `List.hd []`, `1 / 0`, `int_of_string "hello"`.

One way to express this in a function's result is the `option` type (`None` when
there is no answer, `Some x` when there is) and the `result` type (`Error e`
instead of just `None`, so the failure can carry a reason). They are the _typed_
approach to partial functions: the possibility of failure is right there in the
return type, and the compiler will not let you forget to handle it.

The other approach is _exceptions_. An exception is a kind of value that, when
_raised_, interrupts the normal flow of evaluation and propagates up the call
stack until something catches it. They are cheap at the call site (no wrapping
in `Some`, no unwrapping with `match`) but they hide the possibility of failure
from the type. 
