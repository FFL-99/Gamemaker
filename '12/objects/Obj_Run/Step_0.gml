//faz com que quando a seta para baixo seja pressionada, defina um numero aleátorio entre 1 e 3, e caso seja 1, o jogador possa fugir da batalha e perder dinheiro no processo
if keyboard_check_pressed(vk_down) and sprite_index != Spr_Invisible and parar == 0{
	parar = 1;
	sprite_index = Spr_run_Selected;
	if irandom(3) == 1 {
		alarm_set(0, 120);
		obj_game_controller.run_battle = 1;
		obj_game_controller.money -= 5;
		sprite_index = Spr_Invisible
	} else {
		alarm_set(1, 30);
	}
}

if keyboard_check_released(vk_down) and (sprite_index != Spr_Invisible){
	sprite_index = Spr_run;
}