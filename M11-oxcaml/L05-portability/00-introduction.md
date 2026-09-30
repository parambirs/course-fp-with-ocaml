Portability: data-race freedom across domains
=============================================

__Contention:__ once a value is shared across domains, its mutable fields are
off-limits (no writes, and no reads either), unless the access goes through a
synchronised type like atomic.

Contention alone does not finish the data-race story. It governs how a _shared_
value may be touched; it does not say which values become shared in the first
place. 

__Portability__ axis asks "can this value safely cross a domain boundary?" If a
closure would let two domains race on captured mutable state, the answer is no,
and the type checker rejects any attempt to send it to another domain. 

