if (instance_exists(obj_battle_controller)) {
//define a posição do botão
x = (Obj_Magic.x);
y = (Obj_Magic.y - 32);

//define o tamanho do botão
image_xscale = 1.25;

//define que caso o botão seja selecionado, o 1 ataque seja selecionado e se pressinado a tecla S mudar para o 2 ataque
if obj_battle_controller.menu_select == 2 {
	obj_game_controller.attack_mode = 2;
	if magic_Attack == 1 {
		sprite_index = Spr_magic_attack_1;
		if keyboard_check(ord("S")) {
			sprite_index = Spr_magic_attack_2;
			magic_Attack = 2
		}
	}
	//define que caso o 2 ataque seja selecionado e se pressinado a tecla W mudar para o 1 ataque
	if magic_Attack == 2 {
		sprite_index = Spr_magic_attack_2
		if keyboard_check(ord("W")) {
			sprite_index = Spr_magic_attack_1;
			magic_Attack = 1;
		}
	}
}

//faz com que caso o personagem não tenha mana, ou seu turno tenha acabado, desative o botão
if sprite_index == Spr_magic_attack_1 and obj_game_controller.Parar == 1 {
		sprite_index = Spr_magic_attack_1_zero_mana;
}
if sprite_index == Spr_magic_attack_2 and obj_game_controller.Parar == 1 {
		sprite_index = Spr_magic_attack_2_zero_mana;
}

//faz com que o botão suma, caso o botão de ataque leve seja selecionado
image_alpha = (obj_battle_controller.menu_select == 2) ? 1 : 0;
}