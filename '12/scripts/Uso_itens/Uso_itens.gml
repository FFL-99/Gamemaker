function Uso_itens() {
    // Só executa se o menu de itens estiver aberto
    if (!Obj_Item.Item) return;

    var ctrl = obj_game_controller;
    var inv = ctrl.inventario;
    var i = ctrl.item_selecionado;

    // --- 1. NAVEGAÇÃO (Antiga Selecao_Itens) ---
    if (keyboard_check_pressed(ord("S"))) Proximo_item(1);
    if (keyboard_check_pressed(ord("W"))) Proximo_item(-1);

    // --- 2. USO DO ITEM (Antiga Uso_itens) ---
    if (keyboard_check_pressed(vk_enter)) {
        
        if (inv[i].quantidade > 0) {
            // Executa o efeito baseado no item selecionado
            switch(i) {
                case 0: ctrl.Vida = min(ctrl.Vida + 50, ctrl.Vida_max); break;
                case 1: ctrl.Mana = min(ctrl.Mana + 50, ctrl.Mana_max); break;
                case 2: 
                    ctrl.Vida = ctrl.Vida_max; 
                    ctrl.Mana = ctrl.Mana_max; 
                break;
                case 3: 
                    Obj_Player_Battle.Player_Dano = 30;
                    // Note que aqui não setamos Attack = 1 ainda, deixamos para o final da função
                break;
            }

            // Subtrai quantidade e valida estoque
            inv[i].quantidade -= 1;
            
            if (inv[i].quantidade <= 0) {
                // Busca o próximo item disponível automaticamente
                Proximo_item(1); 
            }

            // Finaliza o turno do jogador
            Obj_Player_Battle.player_state = (i == 3) ? 1 : 2; // Estado 1 se for ataque, 2 se for cura/suporte
            Obj_Player_Battle.Item = 1; 
            obj_battle_controller.battle_state = 1;
            
            // Se for um item de dano direto (case 3), garantimos que o player saiba que atacou
            if (i == 3) Obj_Player_Battle.Attack = 1; 
        }
    }
}

function Proximo_item(direcao) {
    var inv = obj_game_controller.inventario;
    var total = array_length(inv);
    var indice = obj_game_controller.item_selecionado;

    repeat(total) {
        indice = (indice + direcao + total) % total;
        if (inv[indice].quantidade > 0) {
            obj_game_controller.item_selecionado = indice;
            return;
        }
    }
}