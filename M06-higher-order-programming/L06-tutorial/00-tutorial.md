The thesis of this module is that the small toolkit of `higher-order functions`,
`map`, `filter`, `fold_left`, `fold_right`, the pipeline operator `|>`, and
function composition is enough to express much list processing without writing
a single hand-coded recursion.

You should not always re-derive standard library functions in real code. Use
`List.length` rather than `List.fold_left (fun n _ -> n + 1) 0`, because the
standard library version expresses intent more clearly and is usually faster.
