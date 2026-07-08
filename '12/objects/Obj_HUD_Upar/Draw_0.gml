//Define a fonte utilizada
draw_set_font(Font2);

if Obj_upar_dano.dano == 0 && Obj_upar_vida.vida == 0 && Obj_upar_mana.mana == 0 {
draw_text(345, 45, "Qual voce deseja upar?");
var upar = obj_upar_controller
	if upar.escolha == 0 {
		draw_text(240, 560, "\\./");
	}
	else if upar.escolha == 1 {
		draw_text(600, 560, "\\./");
	}
	else if upar.escolha == 2 {
		draw_text(1100, 560, "\\./");
	}
}

if Obj_upar_dano.dano == 1 {
	draw_text(345, 630, "Seu dano aumentou em 2");
	timer--
};

if Obj_upar_mana.mana  == 1 {
	draw_text(345, 630, "Sua mana aumentou em 20");	
	timer--
};

if Obj_upar_vida.vida  == 1 {
	draw_text(345, 630, "Sua vida aumentou em 20");	
	timer--
};

if timer == 0 {
	room_goto(obj_game_controller.sala_anterior);	
}