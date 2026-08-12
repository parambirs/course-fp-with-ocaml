(* 
A playing card has a _suit_ and a _rank_, each independent of the other. 
*)
type suit = Spades | Hearts | Diamonds | Clubs

type rank = 
	| Two
	| Three
	| Four
  | Five
  | Six
  | Seven
  | Eight
  | Nine
  | Ten
  | Jack
  | Queen
  | King
  | Ace

type card = { suit : suit; rank : rank }

let ace_of_spades = { suit = Spades; rank = Ace }
(*=> val ace_of_spades : card = {suit = Spades; rank = Ace} *)

let two_of_hearts = { suit = Hearts; rank = Two }
(*=> val two_of_hearts : card = {suit = Hearts; rank = Two} *)
