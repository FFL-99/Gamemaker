
    // --- STEP 1: OPENING THE MENU ---
	if (obj_initial_controller.selecao == 2) {
		sprite_index = Spr_sair;
		if (keyboard_check_pressed(vk_enter)) {
			game_end();
		}
	} 
    else {
        sprite_index = Spr_sair_s;
    }