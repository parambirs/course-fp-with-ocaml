(* 
A file system is built out of two kinds of things: **files**, which hold contents,
and **directories**, which hold _other entries_. The "other entries" can themselves
be either kind, so the structure is recursive

What's in a file system?
Two kinds of entry:
- A file has a name, a size, and access permissions
- A directory has a name, access permissions, and a list of entries inside it

Example:

	home/
	+- alice/
	   +- notes.txt
	   +- photos/
	   |  +- cat.jpg
	   |  +- dog.jpg
   +- thesis.pdf

The recursion bottoms out at the files (the leaves); the branching happens at
directories.
*)

(* 
We will use an _inline record_ inside each variant constructor to keep the fields
self-documenting. Permissions get their own small record type:
*)
type perms = { read : bool; write : bool; exec : bool }

type entry =
	| File of { name : string; size : int; perms : perms }
	| Dir of {
			name : string;
			perms : perms;
			contents : entry list;
		}

let rw = { read = true; write = true; exec = false }
let rx = { read = true; write = false; exec = true }

let notes =
	File { name = "notes.txt"; size = 1284; perms = rw }

let thesis =
	File { name = "thesis.pdf"; size = 3_900_000; perms = rw }

(* 
Constructing the tree:
*)
let cat = 
	File { name = "cat.jpg"; size = 184_000; perms = rw }

let dog =
	File { name = "dog.jpg"; size = 220_000; perms = rw }

let photos =
	Dir 
		{ name = "photos"; perms = rx; contents = [ cat; dog ]}

let alice =
	Dir 
		{
			name = "alice";
			perms = rx;
			contents = [ notes; photos; thesis ];
		}

let home =
	Dir { name = "home"; perms = rx; contents = [ alice ] }
