(* 
The first sentence of a good function spec says what the result _is_. Not how
it is computed, what it _is_. The OCaml convention is to write the function
applied to named arguments, in square brackets, and then state the result:
*)

(** [index_of x xs] is the position of the first occurrence of
    [x] in [xs], counting from zero. *)
val index_of : 'a -> 'a list -> int

(* 
This is called the _returns clause_, and it is a postcondition: given the inputs,
it pins down the output. 
*)

(* 
Notice the word "is". A returns clause is _definitional_: it defines the result
in terms of the inputs. Compare a version you will see in real codebases:

    (** Walks down the list, comparing each element against [x],
        incrementing a counter, until it finds a match. *)

That is an _operational_ description: it narrates the implementation. It tells 
the client nothing the implementation does not already say, it goes stale the
moment the implementation changes, and it does not actually promise anything
about the result.

Definitional, not operational, is the single biggest upgrade you can make to 
your documentation habits.
*)

(* 
A returns clause is often clearer with a concrete example attached. The _examples
clause_ costs one line and saves the client a careful read:
*)

(** [index_of x xs] is the position of the first occurrence of
    [x] in [xs], counting from zero. 
    Example: [index_of "b" ["a"; "b"; "c"] = 1]. *)
val index_of : 'a -> 'a list -> int
