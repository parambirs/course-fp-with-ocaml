The contention axis
===================

A new wrinkle compared to the resource axes: the same value can appear at
different modes in different contexts. A record is `uncontended` while it is
local to one domain, and becomes `contended` the moment another domain can
reach it. The compiler tracks the transition; the modes describe the value's
current situation, not its type.

- __`uncontended`__ (the default): the value is exclusively yours. No other
  domain has access. You may read and write mutable fields freely.
- __`shared`__: the value is shared with other domains, but only for read access.
  You may read but not write any mutable field.
- __`contended`__: the value is shared with other domains, and somewhere there
  may be a writer. You may not read or write mutable fields at all.

The submoding is `uncontended ⊑ shared ⊑ contended`. A value at the stronger
end can be used at any of the weaker positions. "Uncontended" is the strongest
promise (exclusive access); "contended" is the weakest (anyone may write at any
time).


Two rules govern what code can do with these modes:

__Rule 1: if a value is contended, you cannot read or write its mutable fields.__
The write half if obvious; the read half is surprising. It follows from ingredient
3 of a race: the compiler cannot tell at the read site whether some other domain
is mid-write, so the conservative answer is to refuse both.

__Rule 2: everything inside a contended value is also contended.__ You cannot
extract an uncontended component out of a contended container. Without this rule,
Rule 1 would be trivial to launder away: read a mutable structure out through an
immutable field, then mutate it as a fresh uncontended value.

Mode            Meaning                     Read mutable field?   Write?
----            -------                     -------------------   ------
`uncontended`   Exclusive access            Yes                   Yes
`shared`        Shared, reads only          Yes                   No
`contended`     Shared, a writer may exist  __No__                No

