if (obj_game_controller.deve_retornar == true) {
    x = obj_game_controller.posicao_x_room;
    y = obj_game_controller.posicao_y_room;
    obj_game_controller.deve_retornar = false;
}
else if (obj_game_controller.menu_aberto == true) {
    x = obj_game_controller.posicao_x;
    y = obj_game_controller.posicao_y;
    obj_game_controller.menu_aberto = false; 
}
else if (obj_game_controller.saida == true) {
    x = obj_game_controller.target_x;
    y = obj_game_controller.target_y;
    obj_game_controller.saida = false; 
}