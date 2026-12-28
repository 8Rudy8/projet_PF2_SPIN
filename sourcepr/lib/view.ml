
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
  posBriques : (int * int) list;
}

let project (posplayer : int Flux.flux) : frame Flux.flux = 
  let maj_pos (pos : int) (fra : frame) : frame =
    match fra with
    {score = sc; posJoueur = _; posEnnemi = pe; posMissile = pm; posBombes = pbo; posBriques = pbr} -> {score = sc; posJoueur = pos; posEnnemi = pe; posMissile = pm; posBombes = pbo; posBriques = pbr}
  in
  Flux.map2 maj_pos posplayer (Flux.constant ({score = 67; posJoueur = int_of_float(frame_w)/2; posEnnemi ={posPrincipale = (25,800); offset = [|[|true;true|];[|true;true|]|]}; posMissile = Some(200,450); posBombes = [(250,400);(345,321)]; posBriques = [(100,100); (100+brique_w,100);(100,100-brique_h)]}))
let draw (frame : frame) : unit = 
  set_color green;
  fill_rect frame.posJoueur 10 (int_of_float tank_w) (int_of_float Config.tank_h);

  set_color magenta;
  let x0,y0 = frame.posEnnemi.posPrincipale in
  let nx = Array.length frame.posEnnemi.offset in
  let ny = Array.length frame.posEnnemi.offset.(1) in
  let rec draw_ennemy x y =
    match x,y with
    | _,tempy when tempy = ny -> () (*fin*)
    | tempx,_ when tempx = nx ->draw_ennemy 0 (y+1)
    | _,_ -> 
      fill_circle (x0 + x*ennemy_offset) (y0 + y*ennemy_offset) ennemy_size;
      draw_ennemy (x+1) y
  in
  draw_ennemy 0 0;

  set_color cyan;
  match frame.posMissile with
  | None -> ()
  | Some(x,y) -> fill_rect x y missile_w missile_h
