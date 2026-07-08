//Define que o jogador está na batalha
obj_game_controller.nivel = 0;

//define que se o inimigo ficar com vida 0, ele morre
if (obj_game_controller.inimigo_vida <= 0 && enemy_state != 99) {
    enemy_state = 99;
    battle_state = 0;
    alarm[1] = 30;
}

////Define que se o jogador se curar, o inimigo irá atacar
if (Obj_Player_Battle.Cura == 1 ||
    Obj_Player_Battle.Item == 1 ||
    Obj_Player_Battle.Item_Ataque == 1)
{
    Obj_Player_Battle.Cura = 0;
    Obj_Player_Battle.Item = 0;
    Obj_Player_Battle.Item_Ataque = 0;

    obj_battle_controller.battle_state = 1;
}

// Verificar se o inimigo ainda está vivo antes de tentar atacar
if (obj_game_controller.inimigo_vida > 0) {
    
    // GATILHO: Inicia o ataque
    if (obj_battle_controller.battle_state == 2 && enemy_state == 0) {
        enemy_state = 2;
        image_index = 0; 
        image_speed = 1; 
        enemy_hit_done = false;
        
        // MUDAMOS O SPRITE AQUI (No início do ataque)
        switch (obj_game_controller.inimigo) {
			case 3: sprite_index = Spr_Boss_1_Attacking; break;
			case 4: sprite_index = Spr_Boss_2_Attacking; break;
		}
    }

    switch (enemy_state) {
        case 0: // Idle
            switch (obj_game_controller.inimigo) {
				case 3: sprite_index = Spr_Boss_1; break;
				case 4: sprite_index = Spr_Boss_2; break;
			}
            break;

        case 2: // Atacando
            // 1. Aplica o dano no frame correto
            if (!enemy_hit_done && image_index >= (image_number / 2)) { 
                Ataque_Boss(Dano);
                enemy_hit_done = true;
                // Removi a mudança de sprite daqui, ela agora acontece no gatilho acima
            }

            // 2. FIM DA ANIMAÇÃO: Passa o turno de volta
            // Usamos floor() para garantir que a comparação de frames seja precisa
            if (image_index >= image_number - 1) {
                enemy_state = 0;
                obj_battle_controller.battle_state = 0; 
                enemy_hit_done = false;
				Obj_Player_Battle.Ataque_feito = false;
            }
            break;
            
        case 99: // Morte
             switch (obj_game_controller.inimigo) {
				case 3: sprite_index = Spr_Boss_1_Dying; break;
				case 4: sprite_index = Spr_Boss_2_Dying; break;
			} // Se tiver sprite de morte
             break;
    }
}