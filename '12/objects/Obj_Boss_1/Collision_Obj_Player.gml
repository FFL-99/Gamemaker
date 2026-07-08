if obj_game_controller.battle_lock == false {
	obj_game_controller.posicao_x = Obj_Player.x;
	obj_game_controller.posicao_y = Obj_Player.y;
	obj_game_controller.sala_anterior = room;
	obj_game_controller.inimigo = numero;
	obj_game_controller.battle_lock = true;
	room_goto(Battle);
}