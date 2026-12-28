open Libspin

let graphic_format =
  Printf.sprintf " %dx%d+40+8"
    (int_of_float Config.frame_w)
    (int_of_float Config.frame_h)

let () =
  print_endline (Game.game_hello ());  
  let score = Render.render graphic_format Config.dt (View.project (Game.start())) in (*Game.start doit retourner les infos qui composent le flux des frames, cad plusieurs flux*)
  Format.printf "Score final : %d@\n" score
