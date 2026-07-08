if obj_game_controller.inimigo == 3 {
	obj_game_controller.inimigo_vida = 200;
	Dano = 20;
} else if obj_game_controller.inimigo == 4 {
	obj_game_controller.inimigo_vida = 150;
	Dano = 15;
} else {
	instance_destroy();	
}
Enemy_Attack = 0;
Parar = 0;
enemy_state = 0;
enemy_hit_done = false;
battle_state = 0;
Dano_anterior = 0;
obj_game_controller.exp_anterior = 0;