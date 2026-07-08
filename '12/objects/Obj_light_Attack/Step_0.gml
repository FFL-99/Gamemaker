if (instance_exists(obj_battle_controller)) {
//define a posição do botão
x = (Obj_Attack.x + 160);
y = (Obj_Attack.y);

//define o tamanho do botão
image_xscale = 1.25;

//define que caso o botão seja selecionado, o 1 ataque seja selecionado e se pressinado a tecla S mudar para o 2 ataque
if obj_battle_controller.menu_select == 1

{
	obj_game_controller.attack_mode = 1;
	if light_Attack == 1 {
		sprite_index = Spr_light_attack_1;
		if keyboard_check(ord("S")) {
			sprite_index = Spr_light_attack_2;
			light_Attack = 2
		}
	}
	//define que caso o 2 ataque seja selecionado e se pressinado a tecla W mudar para o 1 ataque
	if light_Attack == 2 {
		sprite_index = Spr_light_attack_2
		if keyboard_check(ord("W")) {
			sprite_index = Spr_light_attack_1;
			light_Attack = 1;
		}	
	}
}

//faz com que caso o personagem tenha acabado o turno, desative o botão
if sprite_index == Spr_light_attack_1 and obj_game_controller.Parar == 1 {
		sprite_index = Spr_light_attack_1_desativado;
}
if sprite_index == Spr_light_attack_2 and obj_game_controller.Parar == 1 {
		sprite_index = Spr_light_attack_2_desativado;
}

//faz com que o botão suma, caso o botão de ataque magico seja selecionado
image_alpha = (obj_battle_controller.menu_select == 1) ? 1 : 0;
}