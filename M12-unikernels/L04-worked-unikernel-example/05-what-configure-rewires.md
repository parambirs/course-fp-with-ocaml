What did `configure` actually rewire?
=====================================

The following image illustrates a pair of module graphs of the _same_ source
configured for the two targets.

!(05-whatt-changes.png)

The two graphs are identical except for exactly one node, bottom right: 
`Unix_os.Time` versus `Solo5_os.Time`.

Retargeting an entire operating-system backend is one substituted module and
one package choice; the application never changes.
