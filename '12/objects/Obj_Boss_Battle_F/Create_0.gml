if obj_game_controller.inimigo == 5 {
	obj_game_controller.inimigo_vida = 500;
	Dano = 30;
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
boss_carregando = false;