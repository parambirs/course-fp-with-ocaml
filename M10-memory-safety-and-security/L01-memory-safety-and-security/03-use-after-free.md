Use-after-free (temporal)
=========================

In C, the programmer requests memory with `malloc` and returns it with `free`.
Once you `free` a block, the allocator may hand it to the next `malloc`. If you
keep using the original pointer after that, you are reading bytes the program 
no longer owns. The pointer is to a valid address but that address no longer
belongs to you.

The program `uaf.c` shows the shape: fill a heap-allocated record, free it, then
read it again through the old pointer.

```C
struct session { int user_id; char role[16]; };

struct session *s = malloc(sizeof *s);
s->user_id = 1001;
strcpy(s->role, "guest");
printf("before free: id=%d role=%s\n", s->user_id, s->role);

free(s);                       /* the block goes back to the heap */

/* s is now a DANGLING pointer: reading through it is UB. */
printf("after free:  id=%d role=%s\n", s->user_id, s->role);
```

After `free(s)`, the allocator may hand that block to the next `malloc`, but `s`
still holds its address. The second `printf` reads through that dangling pointer.

In the VM:
```
ocaml-vm:~/m10# make uaf && ./uaf
before free: id=1001 role=guest
after free:  id=1001 role=guest
```

On my mac:
```
> ./uaf
before free: id=1001 role=guest
after free: id=5 role=
```

The read after `free` still returns something, and nothing crashed. That silence
is what makes use-after-free dangerous. The block is now on the allocator's free
list; the next allocation of that size may hand it out, and _then_ the same read
returns someone else's data. What happens depends on the C library, the load, 
and, in an attack, the attacker.

Real-world incident
-------------------

The Chromium team reported in 2020 that 70 percent of 
high-severity Chrome bugs were memory-safety issues, and the largest single 
category, about 36 percent, was use-after-free.
