if obj_menu_controller.selecao == 2 and Obj_HUD_Menu.selecao == 0 {
	sprite_index = Spr_salvar;
	if keyboard_check_pressed(vk_enter) {
		salvo = true;
		Obj_HUD_Menu.selecao = 5;
		Salvar();
	}
} else {
	sprite_index = Spr_salvar_s;	
}

if Obj_HUD_Menu.selecao != 0 {
	sprite_index = Spr_Invisible;
}