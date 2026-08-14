(* 
Null: the billion-dollar mistake
Most mainstream languages have a special value, `null` in Java/Go/C, `None` in
Python, `nil` in Ruby, `undefined` in JavaScript, that means "no value here".
This works, but it has a quiet structural problem: the *type* of a reference
does not tell you whether `null` is a legitimate inhabitant. 

In Java:
		String name = lookup("alice");
		System.out.println(name.length());
Compiles fine. Runs fine if `lookup` returns a real string. Crashes with a
`NullPointerException` if `lookup` returned `null` and the programmer forgot
to check. The type system offered no help.

Every reference might secretly be null; every reader has to remember to check.

Tony Hoare, who introduced null references in 1965 in his ALGOL W design, later
called this his *billion-dollar mistake*.
*)

(* 
The problem is not that "no value" needs a representation; that is a real and
common situation. The problem is that the representation should be *visible in
the type*, so the compiler can force the caller to handle it.
*)

(* 
OCaml's fix: no implicit null. "No value" is its **own type**.

The `option` type
-----------------
*)
type 'a option = None | Some of 'a

(* 
Two constructors:
- `None`: there is no value here.
- `Some x`: there is a value, and that value is `x` (of type `'a`).

Mental model: a **box** that is either _empty_ (`None`) or _contains a value_
(`Some x`).
*)
let x = None
(*=> val x : 'a option = None *)

let y = Some 10
(*=> val y : int option = Some 10 *)

let z = Some "hello"
(*=> val z : string option = Some "hello" *)

(* 
A function whose return type involves `option` is *honest* about maybe-failing.
Compare two signatures:

		val lookup : string -> string		(* never fails, always returns a string *)
		val lookup : string -> string option (* might return None *)

The second signature tells the caller, in the type, that the result might be
absent, and the caller cannot get at the inner string without first handling
the `None` case. The `null`-style signature on the first line is silent about
that possibility, and the failure surfaces as a runtime crash instead of a 
compile-time obligation.
*)

(* 
When to use `option`

Anywhere a domain has a "may be absent" state that is _part of the model_, not 
an exceptional failure. A classic example is a record field that is sometimes 
meaningful and sometimes not.

A student's exam marks:
*)
type student = {
	name : string;
	roll_no : string;
	marks : int;
}
(*
What `marks` value do you put when the student has not yet written the exam? `0`
is wrong: a student could legitimately score zero in an exam. `-1` is a sentinel;
sentinels collide with real values eventually. 
The honest answer is "no value yet", and the type that says so is `int option`:
*)
type student = {
	name : string;
	roll_no : string;
	marks: int option;
}

let alice = { name = "Alice"; roll_no = "CS24"; marks = Some 87 }
(*=> val alice : student = {name = "Alice"; roll_no = "CS24"; marks = Some 87} *)
let bob = { name = "Bob"; roll_no = "CS25"; marks = None }
(*=> val bob : student = {name = "Bob"; roll_no = "CS25"; marks = None} *)

(* 
This is the slogan you will hear in functional-programming circles: *make illegal
states unrepresentable*.
*)

(* 
A rule of thumb for when `option` is the right model: reach for it when the
_consumer_ of the data faces genuine uncertainty about whether a value is there
(a mark not yet entered, a field the source did not supply), not as a stand-in
for a legitimate domain value. If "absent" is itself a meaningful value of the
domain (a score of zero, an empty string the user actually typed), give it an
honest representation of its own; `None` should mean "nothing here", never
"a particular something".
*)
