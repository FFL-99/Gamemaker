if keyboard_check_pressed(vk_right) {
	if escolha = 2 {
		escolha = 0
	} else {
		escolha += 1;
	}
}
if keyboard_check_pressed(vk_left) {
	if escolha = 0 {
		escolha = 2	
	} else {
		escolha -= 1;
	}
}

if escolha = 2 and keyboard_check_pressed(vk_enter) {
	obj_game_controller.Vida_max += 20;
	obj_game_controller.Vida = obj_game_controller.Vida_max;
	Obj_upar_vida.vida = 1
}

if escolha = 1 and keyboard_check_pressed(vk_enter) {
	obj_game_controller.Mana_max += 20;
	obj_game_controller.Mana = obj_game_controller.Mana_max;
	Obj_upar_mana.mana = 1;
}

if escolha = 0 and keyboard_check_pressed(vk_enter) {
	obj_game_controller.dano += 2;
	Obj_upar_dano.dano = 1
}