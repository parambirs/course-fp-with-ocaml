Mode crossing on the contention axis
====================================

The contention axis is where mode crossing matterns most.

- __Immutable types__ mode-cross contention. An `int`, a `string`, an immutable
  record, an `Iarray.t`: every domain can read them simultaneously, because
  there is no write anywhere. The compiler waves them through at every contention
  mode.
- `Atomic.t` mode-crosses contention. The whole point of an atomic is to be
  hammered on by many domains; the runtime guarantees serialise the operations.
  The compiler trusts the atomic.
- __Mutable records, `ref`, `Hashtbl.t`__: do _not_ mode-cross contention. 
  Sharing them means accepting the contention discipline.

This is why the standard fix for a parallel counter is `Atomic.t`: the atomic
mode-crosses contention, so the counter can be read and written from any domain
without the compiler raising an objection.

Type                                  Mode-crosses contention?
----                                  ------------------------
`int`, `string`, immutable records    Yes
`Iarray.t` (immutable arrays)         Yes
`Atomic.t`                            Yes
`ref`, mutable record, `Hashtbl.t`    No
