//Faz com que o texto anunciando que o inimigo morreu suma
obj_game_controller.inimigo_morte = 0;
obj_game_controller.inimigo_invulneravel = 0;
switch (obj_game_controller.inimigo) {
    case 3:
		obj_game_controller.boss[0].derrota = true;
		break;
    case 4:
		obj_game_controller.boss[1].derrota = true;
		break;
}

//manda o jogador para a sala anterior
room_goto(obj_game_controller.sala_anterior);