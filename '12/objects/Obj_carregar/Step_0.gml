if obj_initial_controller.selecao == 1{
	sprite_index = Spr_salvar;
	if keyboard_check_pressed(vk_enter) {
		Carregar();
	}
} else {
	sprite_index = Spr_salvar_s;	
}