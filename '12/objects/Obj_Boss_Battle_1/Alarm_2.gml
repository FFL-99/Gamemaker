//Define que o inimigo morreu
obj_game_controller.inimigo_morte = 1;

//define um timer para mostrar a mensagem que o inimigo morreu, e após o timer encerrar a batalha
alarm_set(3, 120);
sprite_index = Spr_Invisible;
obj_game_controller.inimigo_invulneravel = 1;

switch (obj_game_controller.inimigo) {
	case 3: 
		if obj_game_controller.inventario[4].quantidade == 0 {
			obj_game_controller.inventario[4].quantidade += 1	
		}
		break;
	case 4: 
		if obj_game_controller.inventario[6].quantidade == 0 {
			obj_game_controller.inventario[6].quantidade += 1	
		}
		break;
}
//define o aumento no dinheiro e exp do jogador
switch (obj_game_controller.inimigo) {
	case 3: 
		obj_game_controller.money += 50;
		obj_battle_controller.money_temporario += 50;
		obj_game_controller.exp_player += 200;
		obj_battle_controller.exp_anterior += 200;
		break;
	case 4: 
		obj_game_controller.money += 40;
		obj_battle_controller.money_temporario += 40;
		obj_game_controller.exp_player += 150;
		obj_battle_controller.exp_anterior += 150;
		break;
};

//evita que o botão de ataque leve, e magia pare de funcionar
obj_game_controller.Parar = 0;