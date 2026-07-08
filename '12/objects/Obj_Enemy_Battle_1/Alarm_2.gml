//Define que o inimigo morreu
obj_game_controller.inimigo_morte = 1;

//define um timer para mostrar a mensagem que o inimigo morreu, e após o timer encerrar a batalha
alarm_set(3, 120);
sprite_index = Spr_Invisible;
obj_game_controller.inimigo_invulneravel = 1;

//define o aumento no dinheiro e exp do jogador
switch (obj_game_controller.inimigo) {
	case 1: 
		obj_game_controller.money += 5;
		obj_battle_controller.money_temporario += 3;
		obj_game_controller.exp_player += 50;
		obj_battle_controller.exp_anterior += 50;
		break;
	case 2: 
		obj_game_controller.money += 3;
		obj_battle_controller.money_temporario += 3;
		obj_game_controller.exp_player += 30;
		obj_battle_controller.exp_anterior += 30;
		break;
};

//evita que o botão de ataque leve, e magia pare de funcionar
obj_game_controller.Parar = 0;