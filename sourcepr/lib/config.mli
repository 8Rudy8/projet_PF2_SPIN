val frequence : float
(** 60, en hertz. *)

val dt : float
(** [1 / frequence], en secondes. *)

val frame_w : float
(** Largeur de la fenêtre, en pixels. *)

val frame_h : float
(** Hauteur de la fenêtre, en pixels. *)

val tank_w : float
(** Largeur du tank, en pixels. [Input.controls] borne l'abscisse de la souris
    pour qu'un tank de cette largeur reste dans le cadre. *)

val tank_h : float
(** Hauteur du tank *)

val missile_w : int
(** Largeur du missile *)

val missile_h : int
(** Hauteur du missile *)

val ennemy_offset : int
(** Ecart en pixel entre chaque ennemy selon x et y*)

val ennemy_size : int
(** Taille (Diamètre) en pixel de chaque ennemy*)

val bombe_size : int
(** Taille (Diamètre) en pixel d'une bombe*)

val brique_w : int
(** Largeur d'une brique *)

val brique_h : int
(** Hauteur d'une brique *)
