What a data race is
===================

Two threads race when they make two memory accesses (each a read or a write) 
such that:
- the accesses target the __same location__,
- at least __one of them is a write__, and
- __no synchronisation__ orders one access before the other.

The third condition is the precise version of "at the same time". Nothing in the
program (a lock, a join, an atomic operation) decides which access goes first,
so on any given run either might. Two reads racing is fine: neither changes
anything, so the order does not matter. A read racing with a write, or two 
writes racing, is the problem: the result depends on who got there first, and
nothing in the program decided who that was.

In C, the smallest racy program is two threads, one writing a location, one 
reading it, with nothing ordering the two accesses:

```C
long x = 0;     /* condition 1: the same location, x */

void *t1(void *_) { x = 1;      return NULL; }  /* 2: one is a write */
void *t2(void *_) { long r = x; return NULL; }  /* ... one reads */

/* main starts t1 and t2 together; no lock, no join between
   the accesses: condition 3, nothing orders them */
```

