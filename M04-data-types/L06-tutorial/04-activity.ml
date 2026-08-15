(* 
Extend `entry` with a new constructor `Symlink` carrying a `name` and a `target`
(both strings). Then construct a directory whose `contents` list contains:
- the regular file `notes.txt` from earlier, and
- a symlink named `"latest.txt"` whose `target` is `"notes.txt"`.
*)
type perms = { read : bool; write : bool; exec : bool }

type entry =
	| File of { name : string; size : int; perms : perms }
	| Dir of {
			name : string;
			perms : perms;
			contents : entry list;
		}
	| Symlink of { name : string; target : string }

let rw = { read = true; write = true; exec = false }

let notes =
	File { name = "notes.txt"; size = 1284; perms = rw }

let latest =
	Symlink { name = "latest.txt"; target = "notes.txt" }

let alice = 
	Dir { name = "alice"; perms = rw; contents = [ notes; latest ] }
