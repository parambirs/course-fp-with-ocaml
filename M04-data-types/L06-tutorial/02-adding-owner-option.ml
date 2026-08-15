(* 
Some entries have an owner (a user that owns the file or directory); some, for
our purposes, do not (think of a public-read mount, or an entry whose owner data
is missing from a backup). The "may or may not be present" pattern is exactly
what `option` is for. We add an `owner` field of type `string option` to both
variants:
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

let owned =
	File
		{
			name = "notes.txt";
			size = 1284;
			perms = rw;
			owner = Some "alice";
		}

let anonymous =
	File
		{
			name = "backup.bin";
			size = 9_000;
			perms = rw;
			owner = None;
		}
