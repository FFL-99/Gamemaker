if obj_menu_controller.selecao == 1 and Obj_HUD_Menu.selecao == 0 {
	sprite_index = Spr_status;
	if keyboard_check_pressed(vk_enter) {
		room_goto(Estastatisticas);
	}
} else {
	sprite_index = Spr_status_s;	
}

if Obj_HUD_Menu.selecao != 0 {
	sprite_index = Spr_Invisible;
}