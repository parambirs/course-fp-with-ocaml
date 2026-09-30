The portability axis
====================

OxCaml's __portability__ axis has two modes:

- __`nonportable`__ (the default): the value is not safe to send to another 
  domain.
- __`portable`__: the value is safe to send to another domain. A `portable`
  function is one that can be safely called from any domain.

The submoding is `portable ⊑ nonportable`. A `portable` value can be used
anywhere a `nonportable` value is expected ("safe to ship" is a stronger promise
than "not safe to ship"). The reverse is rejected.

The critical constraint: __inside a `portable` function, all captured values
from the outer scope are treated as `contended`__. If the function runs on
another domain, the original domain might be touching the captured values at
the same moment. Capturing is fine; what the contention rules then forbid is
touching the captures' mutable parts.

Mode                      Meaning
----                      -------
`nonportable` (default)   Not safe to send to another domain
`portable`                Safe to call from any domain
