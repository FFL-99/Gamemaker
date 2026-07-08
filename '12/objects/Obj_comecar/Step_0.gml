if obj_initial_controller.selecao == 0{
	sprite_index = Spr_retornar;
	if keyboard_check_pressed(vk_enter) {
		room_goto(Room1);
	}
} else {
	sprite_index = Spr_retornar_s;	
}