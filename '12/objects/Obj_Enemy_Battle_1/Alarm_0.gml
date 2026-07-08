//Para a animação de ataque do inimigo, e libera para o jogador poder fazer ações
sprite_index = (obj_game_controller.inimigo == 1) ? Spr_Enemy_1 : Spr_Enemy_2;
obj_game_controller.Parar = 0;
obj_game_controller.inimigo_invulneravel = 0;