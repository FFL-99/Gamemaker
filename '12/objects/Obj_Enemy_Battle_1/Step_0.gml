//Define que o jogador está na batalha
obj_game_controller.nivel = 0;

// define que se o inimigo ficar com vida 0, ele morre
if (obj_game_controller.inimigo_vida <= 0 && enemy_state != 99) {
    enemy_state = 99;
    obj_battle_controller.battle_state = 0;
    alarm[1] = 30;
    exit; // Para tudo aqui se ele morreu
}

// 2. Lógica de ataque
if (obj_game_controller.inimigo_vida > 0) {
    
    // GATILHO: Inicia o ataque
    if (obj_battle_controller.battle_state == 2 && enemy_state == 0) {
        enemy_state = 2;
        image_index = 0; 
        image_speed = 1; 
        enemy_hit_done = false;
        
        // MUDAMOS O SPRITE AQUI (No início do ataque)
        sprite_index = (obj_game_controller.inimigo == 1) ? Spr_Enemy_1_Attacking : Spr_Enemy_2_Attacking;
    }

    switch (enemy_state) {
        case 0: // Idle
            sprite_index = (obj_game_controller.inimigo == 1) ? Spr_Enemy_1 : Spr_Enemy_2;
            break;

        case 2: // Atacando
            // 1. Aplica o dano no frame correto
            if (!enemy_hit_done && image_index >= (image_number / 2)) { 
                Ataque_Inimigo(Dano);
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
			
			// After the enemy turn or end of item effect
			Obj_Player_Battle.Attack = 0;
			obj_battle_controller.battle_state = 0;
			Obj_Player_Battle.Item = 0;
            break;
            
        case 99: // Morte
             sprite_index = (obj_game_controller.inimigo == 1) ? Spr_Enemy_1_Dying : Spr_Enemy_2_Dying; // Se tiver sprite de morte
             break;
    }
}