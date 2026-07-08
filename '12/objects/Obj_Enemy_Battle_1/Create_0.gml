if obj_game_controller.inimigo == 1 {
	obj_game_controller.inimigo_vida = 100;
	Dano = 10;
} else if obj_game_controller.inimigo == 2 {
	obj_game_controller.inimigo_vida = 80;
	Dano = 5;
} else {
	instance_destroy();	
}
correcao = 0;
Enemy_Attack = 0;
Parar = 0;
enemy_state = 0;
enemy_hit_done = false;
battle_state = 0;
ataque = 0
Dano_anterior = 0;
obj_game_controller.exp_anterior = 0;