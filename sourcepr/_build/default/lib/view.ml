
open Config
open Graphics

type ennemisframe = {
    posPrincipale : int * int;
    offset : (bool) array array;
}

(** La projection du jeu sur une image. Aucune règle de jeu ici. *)
type frame = {
  score : int;
  posJoueur : int;
  posEnnemi : ennemisframe;
  posMissile : (int * int) option;
  posBombes : (int * int) list;
  posBriques : (int * int) list list;

}

let project () : frame Flux.flux = Flux.constant ({score = 67; posJoueur = int_of_float(frame_w)/2; posEnnemi ={posPrincipale = (0,0); offset = [|[|true;true|];[|true;true|]|]}; posMissile = None; posBombes = []; posBriques = []})
let draw (frame : frame) : unit = 
  set_color yellow;
  fill_rect frame.posJoueur 10 20 20
