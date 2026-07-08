if (instance_exists(obj_battle_controller)) {
//Define a fonte do texto
draw_set_font(Font1);

//Mostra a vida do jogador
if obj_game_controller.Vida >= 0 {
	draw_text(30, 20, "Vida:" + string(obj_game_controller.Vida) + "/" + string(obj_game_controller.Vida_max));
}
else {
	draw_text(30, 20, "Vida:0/" + string(obj_game_controller.Vida_max));
}

//Mostra a vida do inimigo
if obj_game_controller.inimigo_vida >= 0 {
	draw_text(1000, 20, "Vida do Inimigo:" + string(round(obj_game_controller.inimigo_vida)));
}
else {
	draw_text(1000, 20, "Vida do Inimigo:0");
}

//Mostra a mana do jogador
draw_text(30, 80, "Mana:" + string(obj_game_controller.Mana) + "/" + string(obj_game_controller.Mana_max));

//Mostra a mensagem que o jogador fugiu, se ele fugir
if obj_game_controller.run_battle == 1 {
	draw_text((Obj_Run.x - 200), (Obj_Run.y - 50), "Voce fugiu e perdeu 5 de dinheiro");	
}

//Mostra a mensagem que o inimigo morreu
if obj_game_controller.inimigo_morte == 1{
	draw_text(368, 300, "Voce ganhou " + string(obj_battle_controller.money_temporario) +  " de dinheiro, e " + string(round(obj_battle_controller.exp_anterior)) + " de exp");	
}

//Mostra o exp do jogador
draw_text(30, 140, "Exp:" + string(round(obj_game_controller.exp_player)) + "/" + string(round(obj_game_controller.exp_necessario)));

for (var i = 0; i < array_length(obj_battle_controller.bad_effects); i++) {
        if (obj_battle_controller.bad_effects[i].efeito) {
            draw_text(30, 200, obj_battle_controller.bad_effects[i].nome)
        }
    }
}