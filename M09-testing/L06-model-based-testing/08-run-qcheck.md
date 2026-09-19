Watch QCheck catch a real bug
=============================

Running Qcheck after commenting out `q.back <- []` in the dequeue implementation
results in Qcheck detecting the bug:

```
--- Failure --------------------------------------------------------------------

Test queue matches reference failed (9 shrink steps):

[Enqueue 0; Dequeue; Dequeue]
```

Different runs can result in different sequences that find the bug:

```
--- Failure --------------------------------------------------------------------

Test queue matches reference failed (6 shrink steps):

[Enqueue 0; Dequeue; Size]
```

A unit-test suite would need to _think_ of this scenario; the model-based test
_generates_ it. This is the value proposition.
