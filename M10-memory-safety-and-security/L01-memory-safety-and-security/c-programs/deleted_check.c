#include <stdio.h>
#include <limits.h>

/* Returns 1 if adding 100 to x would "overflow" (wrap negative). */
int will_overflow(int x) {
    return (x + 100) < x;   /* UB when x is near INT_MAX */
}

int main(void) {
    int x = INT_MAX - 50;
    if (will_overflow(x))
        printf("guard fired: %d + 100 would overflow\n", x);
    else
        printf("no overflow reported for %d + 100\n", x);

    return 0;
}

/*
`x + 100 < x` can only be true if signed overflow happened, and signed overflow
is undefined, so the compiler is entitled to assume it never does, concludes
`x + 100 < x` is always false, and deletes the whole `if`. 

You can watch it happen in the terminal. Compiled normally the guard is gone and
the message never prints; compiled with `-fwrapv`, which tells the compiler to
_define_ signed overflow as wraparound, the UB assumption is gone, the guard
can be true, and it fires. Both builds use `-O2`; the only difference is whether
overflow is undefined.
*/

/*=>
> make check_ub check_safe 
cc -O2 -o check_ub deleted_check.c
cc -O2 -fwrapv -o check_safe deleted_check.c

> ./check_ub
no overflow reported for 2147483597 + 100

> ./check_safe
guard fired: 2147483597 + 100 would overflow
*/
