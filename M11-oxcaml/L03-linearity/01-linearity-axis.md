The linearity axis, mechanically
================================

Two modes:
- __`many`__ (the default): the value may be used any number of times in the 
  future. This is the normal world: a string, an integer, a list, a function
  value can be referenced many times.
- __`once`__: the value will be used at most once. After that use, the binding
  is consumed; the compiler refuses any further references to it.

The submoding is `many ⊑ once`. A `many` value can be used anywhere a `once`
value is expected. The intuition: "use many times" is a _stronger_ promise than
"use at most once". If you can use it many times, you can use it once and then
stop. A `once` value cannot satisfy a context that may use the value many times.

For example, `val close : t @ once -> unit` says that `close` takes a `t` at 
mode `once`. Calling `close` consumes that single use. 

Mode            Meaning                   Future uses
----            -------                   -----------
many (default)  Use any number of times   Unbounded
once            Use at most once          One
