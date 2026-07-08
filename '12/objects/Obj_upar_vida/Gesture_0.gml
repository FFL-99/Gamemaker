//Faz com que caso o botão seja clicado, a vida do jogador aumente em 5, ele recupere a vida e volte a sala anterior
obj_game_controller.Vida_max += 20;
obj_game_controller.Vida = obj_game_controller.Vida_max;
vida = 1
alarm_set(0, 30);
sprite_index = Spr_Invisible;