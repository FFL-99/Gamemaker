// Step Event: Obj_Sair
if (instance_exists(Obj_HUD_Menu)) {
    
    // Use 'var' to make typing shorter and easier to read
    var _hud = Obj_HUD_Menu;

    // --- STEP 1: OPENING THE MENU ---
	if (obj_menu_controller.selecao == 3 && _hud.selecao == 0) {
		sprite_index = Spr_sair;
		if (keyboard_check_pressed(vk_enter)) {
			_hud.selecao = 1;
			io_clear(); // <--- ADD THIS: Stop Enter from triggering the next if-statement
		}
	} 
    else {
        sprite_index = Spr_sair_s;
    }

    // --- STEP 2: CONFIRM EXIT ("Deseja Sair?") ---
    // Using 'else if' prevents the jump from 1 directly to 3
    if (_hud.selecao == 1) {
        if (keyboard_check_pressed(ord("S"))) _hud.selecao = 2;
        if (keyboard_check_pressed(vk_enter)) _hud.selecao = 3; 
    } 
    else if (_hud.selecao == 2) {
        if (keyboard_check_pressed(ord("W"))) _hud.selecao = 1;
        if (keyboard_check_pressed(vk_enter)) _hud.selecao = 0; 
    }

    // --- STEP 3: CONFIRM SAVE ("Deseja Salvar?") ---
    else if (_hud.selecao == 3) {
        if (keyboard_check_pressed(ord("S"))) _hud.selecao = 4;
        if (keyboard_check_pressed(vk_enter)) {
            Salvar();
            game_end();
        }
    } 
    else if (_hud.selecao == 4) {
        if (keyboard_check_pressed(ord("W"))) _hud.selecao = 3;
        if (keyboard_check_pressed(vk_enter)) {
            game_end();
        }
    }

    // --- STEP 4: VISIBILITY ---
    if (_hud.selecao != 0) {
        sprite_index = Spr_Invisible;
    }
}