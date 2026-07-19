open Printf

let rec sieve = function
	| [] -> []
	| p :: rest -> 
		p :: sieve (List.filter (fun n -> n mod p <> 0) rest)
(*=> val sieve : int list -> int list = <fun> *)

let rec range a b =
	if a > b then [] else a :: range (a + 1) b
(*=> val range : int -> int -> int list = <fun> *)

let nums = range 2 50
(*=> val nums : int list =
  [2; 3; 4; 5; 6; 7; 8; 9; 10; 11; 12; 13; 14; 15; 16; 17; 18; 19; 20; 21;
   22; 23; 24; 25; 26; 27; 28; 29; 30; 31; 32; 33; 34; 35; 36; 37; 38; 39;
   40; 41; 42; 43; 44; 45; 46; 47; 48; 49; 50] *)

let primes = sieve nums
(*=> val primes : int list =
  [2; 3; 5; 7; 11; 13; 17; 19; 23; 29; 31; 37; 41; 43; 47] *)
  
let () = List.iter (printf "%d ") primes
