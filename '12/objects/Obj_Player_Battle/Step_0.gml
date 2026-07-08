// --- DENTRO DO STEP DO Obj_player_battle ---

if (obj_game_controller.Vida <= 0) {
    player_state = 99;
}

switch (player_state) {

    case 1: // JOGADOR ATACANDO (Físico ou Magia)
		 if Ataque_feito == false {
			obj_game_controller.inimigo_vida -= (Player_Dano + obj_game_controller.arma_Dano);
			Ataque_feito = true;
		 }
		
		if obj_game_controller.arma_atual == 1 {
			sprite_index = Spr_Player_Attacking_2; 
		} else if obj_game_controller.arma_atual == 2 {
			sprite_index = Spr_Player_Attacking_3; 	
		} else {
			sprite_index = Spr_Player_Attacking_1; 	
		}

        // Verifica se a animação de ataque chegou no último frame
        if (image_index >= image_number - 1) {
            
            // 1. Zera as variáveis de ataque do jogador
            Attack = 0;

            // 2. Termina o ataque e PASSA O TURNO PARA O INIMIGO
            player_state = 0;
            obj_battle_controller.battle_state = 2; 
        }
    break;

    case 2: // JOGADOR CURANDO
        sprite_index = Spr_Player_Healing; 

        if (image_index >= image_number - 1) {
            Cura = 0;
            Item = 0;
            player_state = 0; 
            obj_battle_controller.battle_state = 2; // Continua a batalha
        }
    break;

    case 3: // JOGADOR PARALISADO
        sprite_index = Spr_Player_Paralyzed; 

        if (image_index >= image_number - 1) {
            player_state = 0; 
            obj_battle_controller.battle_state = 2; // Continua a batalha
        }
    break;

    case 99: // JOGADOR MORTO
        sprite_index = Spr_Player_Dying; 

        if (image_index >= image_number - 1) {
            room_goto(Morte);
        }
    break;

    default: // PARADO (IDLE)
        sprite_index = Spr_Player_Battle; 
    break;
}