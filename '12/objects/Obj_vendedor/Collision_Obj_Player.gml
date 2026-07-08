if keyboard_check_pressed(ord("Z")) {
	obj_game_controller.posicao_x = other.x;
	obj_game_controller.posicao_y = other.y;
	obj_game_controller.sala_anterior = room;
	obj_game_controller.deve_retornar = true;
	room_goto(Loja);
}