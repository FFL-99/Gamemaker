//Define o tempo da animação de morte
alarm_set(2, 26);
switch (obj_game_controller.inimigo) {
	case 3: sprite_index = Spr_Boss_1_Dying; break;
	case 4: sprite_index = Spr_Boss_2_Dying; break;
} // Se tiver sprite de morte