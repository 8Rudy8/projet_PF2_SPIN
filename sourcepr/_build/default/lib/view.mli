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

val project : unit -> frame Flux.flux
(** [project ()] produit le flux des éléments du jeu qui ont vocation à être
    affichés. Le résultat s'arrête quand l'un de ces flux s'arrête. *)

val draw : frame -> unit
(** [draw frame] dessine les entités de [frame]. *)
