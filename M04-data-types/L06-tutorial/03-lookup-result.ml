(* 
A common operation a consumer will write is "find the entry at path /home/alice.jpg".
That operation can succeed (return the entry) or fail in two different ways: the
path may not exist, or the entry may exist but the consumer may lack read permission
on it. Plain `option` cannot distinguish those two outcomes; `result` can.
*)

(* 
We declare a domain type for the failure reason:
*)
type lookup_error = Not_found | Permission_denied

(* 
The signature of the lookup function will then be:

	val lookup : entry -> string list -> (entry, lookup_error) result

(`string list` is the path, broken into segments; the result is either the
found `entry` or one of the two failure reasons)
*)

type perms = { read : bool; write : bool; exec : bool }

type entry =
	| File of { 
			name : string; 
			size : int; 
			perms : perms;
			owner: string option;
		}
	| Dir of {
			name : string;
			perms : perms;
			contents : entry list;
			owner: string option;
		}

let rw = { read = true; write = true; exec = false }

let ok_result : (entry, lookup_error) result =
	Ok
		(File
			{
				name = "notes.txt";
				size = 1284;
				perms = rw;
				owner = Some "alice";
			})

let missing : (entry, lookup_error) result = Error Not_found

let blocked : (entry, lookup_error) result = Error Permission_denied
