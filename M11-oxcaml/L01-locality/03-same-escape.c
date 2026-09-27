/*
The same escape, in C
---------------------

The escaping handle is one instance of a general hazard: a value outliving the
scope that owns it. In C, a function can return a pointer to one of its own
stack locals:
*/
#include <stdio.h>
#include <string.h>

char *greeting(void) {
  char buf[16];
  strcpy(buf, "hello");
  return buf;   /* &buf into greeting's frame */
}

void clobber(void) {  /* reuses the just-freed stack space */
  char junk[16];
  strcpy(junk, "###############");
}

int main(void) {
  char *p = greeting();   /* p points into a frame that is now gone */
  clobber();              /* overwrites those bytes */
  printf("%s\n", p);      /* no longer "hello" */
}

/*

]> cc 03-same-escape.c
03-same-escape.c:15:10: warning: address of stack memory associated with local variable 'buf'
      returned [-Wreturn-stack-address]
   15 |   return buf;   /* &buf into greeting's frame * /
      |          ^~~
1 warning generated.
*/

/*
> ./a.out
??Ȁ
*/
