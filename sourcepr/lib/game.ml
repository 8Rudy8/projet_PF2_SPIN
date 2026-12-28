open Config
open Input

let game_hello () = "Hello!"

let start (): int Flux.flux =
  (* calculer la frame suivante en fonction des inputs :
  on n'a pas besoin des positions du joueur

  let rec to_next_frame(inputs : Input.t Flux.flux): int Flux.flux =
    match Flux.uncons inputs with
    | None -> failwith("pas de souris détectée")
    | Some (inp, next_inputs) -> Flux.cons (int_of_float inp.x) (to_next_frame next_inputs)
  in
  let inputs : Input.t Flux.flux = Input.controls in 
  let positions = Flux.constant ((int_of_float frame_w)/2) in
  match Flux.uncons positions with
  | None -> failwith("erreur : fin flux positions joueur")
  | Some (posplayer, newpositions) -> Flux.cons posplayer (to_next_frame inputs)
  *)
  Flux.map (fun (inp : Input.t) : int -> int_of_float (inp.x -. tank_w /. 2.)) Input.controls