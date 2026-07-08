if (instance_exists(obj_game_controller)) and Obj_HUD_Menu.selecao == 0 {
	if obj_menu_controller.selecao == 0 {
		sprite_index = Spr_retornar;
		if keyboard_check_pressed(vk_enter) {
			room_goto(obj_game_controller.sala_anterior);
		}
	} else {
		sprite_index = Spr_retornar_s;	
	}
}

if Obj_HUD_Menu.selecao != 0 {
	sprite_index = Spr_Invisible;
}