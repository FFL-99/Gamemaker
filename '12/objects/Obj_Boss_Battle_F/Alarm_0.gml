//Para a animação de ataque do inimigo, e libera para o jogador poder fazer ações
switch (obj_game_controller.inimigo) {
    case 5: sprite_index = Spr_Boss_1; break;
}
obj_game_controller.Parar = 0;

obj_game_controller.inimigo_invulneravel = 0;