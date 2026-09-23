/* Data race. Two threads each add 1 to the same counter a million
   times, with no lock. `counter++` is read-modify-write: the two
   threads interleave and lose updates, so the total comes out short
   and varies from run to run. In C this is undefined behaviour.

   cc -O0 -o race race.c -lpthread && ./race

   Built at -O0 deliberately; at -O2 the optimiser turns the loop into
   one `counter += ITERS`, which hides the race.
*/

#include <pthread.h>
#include <stdio.h>

#define ITERS 1000000

static long counter = 0;    /* shared, unsynchronised */

void *bump(void *arg) {
    (void) arg;
    for (int i = 0; i < ITERS; i++)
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
    return 0;
}
