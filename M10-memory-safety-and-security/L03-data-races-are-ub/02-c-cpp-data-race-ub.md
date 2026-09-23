In C and C++, a data race is undefined behaviour
================================================

A program with a data race has no defined meaning at all, exactly like an
out-of-bounds write or a use-after-free. Note the scope: it is _the whole 
program_ that loses its meaning, not just the racy line. A concurrent C program
containing a single data race, anywhere, can do anything at all. The optimiser
is allowed to assume races do not happen and to transform code on that 
assumption, and the transformations are not confined to the racy location: a
race on one variable can make two reads of a completely unrelated variable
disagree, with no concurrent write to that variable anywhere in the program.
This is exactly the failure OCaml's memory model rules out.

The most visible everyday symptom is _lost updates_. Here is a small C program:
two threads each add `1` to the same counter a million times, with no lock.
The arithmetic says the total should be two million. It is not, and it changes
from run to run, because `counter++` is really three steps (read, add one, write
back) and the two threads interleave those steps and overwrite each other.

```C
/* race.c */
#include <pthread.h>
#include <stdio.h>

static long counter = 0;    /* shared, unsynchronised */

void *bump(void *_) {
    for (int i = 0; i < 1000000; i++)
        counter++;      /* read + add + write: RACE */

    return NULL;
}

int main(void) {
    pthread_t first, second;
    pthread_create(&first, NULL, bump, NULL);   /* start thread 1 */
    pthread_create(&second, NULL, bump, NULL);  /* start thread 2 */
    pthread_join(first, NULL);                  /* wait for both */
    pthread_join(second, NULL);
    printf("expected 2000000, got %ld\n", counter);
}
```

Both threads execute `bump` against the same global `counter`. There is no lock
between the read and write inside `counter++`, so the accesses race.

On a multi-core machine the lost updates are plain (the in-browser VM has a 
single emulated core, so it cannot reproduce them, which is itself a lesson: a
race can hide entirely depending on the hardware and the schedule).

```
> cc -O0 -o race race.c -lpthread && ./race
expected 2000000, got 1007697

> ./race
expected 2000000, got 1025018
```

This is the _benign_ face of the bug. The malign face is that, because the race
is UB, the optimiser may do far worse: it can cache the counter in a register,
reorder the writes, or delete code it "proves" is unreachable. 