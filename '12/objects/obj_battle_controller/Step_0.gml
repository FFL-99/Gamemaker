// --- LÓGICA DE INÍCIO DE TURNO E STATUS ---
if (battle_state == 0) {
    if (!turno_processado) {
        for (var i = 0; i < array_length(bad_effects); i++) {
            var _eff = bad_effects[i];
            
            if (_eff.efeito) {
                // 1. Reduz a duração
                _eff.duracao -= 1;
                
                // 2. Lógica por Nome (Mais seguro que por índice)
                switch(_eff.nome) {
                    case "Envenenado":
                        obj_game_controller.Vida -= 10;
                        if (obj_game_controller.Vida <= 0) {
                            Obj_Player_Battle.player_state = 99; // Estado de Morte
                            exit;
                        }
                    break;

                    case "Fraco":
                    break;
                }

                // 3. Desativa o efeito se a duração zerar
                if (_eff.duracao <= 0) {
                    _eff.efeito = false;
                    
                    // SE ERA QUEIMADURA, devolve exatamente o que foi tirado
                    if (_eff.nome == "Fraco" && _eff.aplicado) {
                        obj_game_controller.dano += _eff.valor_reduzido_geral;
						obj_game_controller.arma_Dano += _eff.valor_reduzido_arma;
                        
                        _eff.valor_reduzido_geral = 0;
						_eff.valor_reduzido_arma = 0;
						
						_eff.aplicado = true;
                    }
                }
            }
        }
        turno_processado = true;
    }
} else {
    turno_processado = false; 
}

// --- INPUTS ---
var _dir = keyboard_check_pressed(vk_right);
var _esq = keyboard_check_pressed(vk_left);
var _up  = keyboard_check_pressed(vk_up);

if (_dir) { menu_select = 1; Obj_Item.Item = false; } 
if (_up)  { menu_select = 2; Obj_Item.Item = false; } 
if (_esq) { menu_select = 3; Obj_Item.Item = true; } 

// --- EXECUÇÃO DA AÇÃO (VK_ENTER) ---
if (keyboard_check_pressed(vk_enter)) {
    
    // CASO PARALISIA (Melhorado para procurar pelo nome)
    var _paralisado = false;
    for(var i=0; i<array_length(bad_effects); i++) {
        if(bad_effects[i].nome == "Paralisado" && bad_effects[i].efeito) {
            _paralisado = true;
            break;
        }
    }

    if (_paralisado) {
        battle_state = 1; 
        Obj_Player_Battle.player_state = 3; // Estado de "travado"
        Obj_Player_Battle.image_index = 0;
        exit; 
    }

    // SE NÃO ESTIVER PARALISADO
    if (Obj_Player_Battle.Attack == 0 && obj_game_controller.Parar == 0) {
        
        // Aplica o estado de batalha primeiro para evitar múltiplos cliques
        obj_battle_controller.battle_state = 1;

        // ATAQUE FÍSICO
        if (menu_select == 1) {
            var _bonus = (Obj_light_Attack.light_Attack == 2) ? 2 : 0;
            Obj_Player_Battle.Player_Dano = obj_game_controller.dano + _bonus;
            Obj_Player_Battle.player_state = 1;
            Obj_Player_Battle.Attack = 1; 
        }

        // MAGIA
        if (menu_select == 2) {
            // Ataque
            if (Obj_magic_Attack.magic_Attack == 1 && obj_game_controller.Mana >= 10) {
                Obj_Player_Battle.Player_Dano = obj_game_controller.dano + 14; 
                obj_game_controller.Mana -= 10; 
                Obj_Player_Battle.player_state = 1;
                Obj_Player_Battle.Attack = 1; 
            }
            // Cura
            else if (Obj_magic_Attack.magic_Attack == 2 && obj_game_controller.Mana >= 20) {
                obj_game_controller.Mana -= 20;
                obj_game_controller.Vida = min(obj_game_controller.Vida + 50, obj_game_controller.Vida_max);
                Obj_Player_Battle.player_state = 2; 
                Obj_Player_Battle.Cura = 1; 
            } else {
                // Se não tem mana, cancela a mudança de estado de batalha
                obj_battle_controller.battle_state = 0;
            }
        }

        // ITEM
        if (menu_select == 3) {
            Obj_Player_Battle.Item = 1;
            Obj_Player_Battle.Player_Dano = 0;
            Obj_Player_Battle.player_state = 2;
        }
        
		
		if (Obj_Player_Battle.Attack == 1 && Obj_Player_Battle.Item == 1) {
			// Reset for next turn
			Obj_Player_Battle.Attack = 0;
			Obj_Player_Battle.Item = 0;
		}
		
        attack_confirmed = false; 
    }
}