# Where else does this come up?

The pattern is worth learning because the same `'a t` + `return` + `bind` shape
recurs everywhere, with `t` different each time:

- `'a option`: maybe a value
- `('a, 'e) result`: a value or an error with information
- `'a list`: zero, one, or many values; `bind` is flat-map across all of them 
  (the list monad)
- `state -> 'a * state`: a value threaded against ambient state
- `'a Lwt.t` / `'a Eio.Promise.t`: a value available after I/O completes 
  (concurrent programming)
- `'a parser`: a parser consuming input (parser combinators)

One notation (`let*`), one intuition, many concrete monads.

Build the habit of asking "is this shape a monad?" whenever you write a computation
that may not produce a plain value, and you will spot the pattern far more often
than you would expect.
