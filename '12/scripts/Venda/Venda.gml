function Venda(){
    var ctrl = obj_game_controller;
    var inv = ctrl.inventario;
    var i = ctrl.item_selecionado;

    if (keyboard_check_pressed(ord("S"))) troca_item(1);
    if (keyboard_check_pressed(ord("W"))) troca_item(-1);

    if (keyboard_check_pressed(vk_enter)) {
        show_debug_message("=== VALIDAÇÃO DE VENDA ===");
        show_debug_message("ID do Controller: " + string(ctrl.id));
        show_debug_message("Dinheiro ANTES de clicar: " + string(ctrl.money));
        show_debug_message("Item selecionado (i): " + string(i) + " | Nome: " + string(inv[i].nome));
        show_debug_message("Quantidade do item: " + string(inv[i].quantidade));
        
        if (i >= 0 and i <= 6 and inv[i].quantidade > 0) {
            var valor_ganho = 0;
            switch(i) {
                case 0: valor_ganho = 2; break;
                case 1: valor_ganho = 5; break;
                case 2: valor_ganho = 25; break;
                case 3: valor_ganho = 20; break;
                case 4: valor_ganho = 100; break;
                case 5: valor_ganho = 20; break;
                case 6: valor_ganho = 100; break;
            }

            ctrl.money += valor_ganho;
            inv[i].quantidade -= 1;
            
            show_debug_message("Dinheiro DEPOIS de somar: " + string(ctrl.money));
            
            if (inv[i].quantidade <= 0) {
                troca_item(1); 
            }
        } else {
            show_debug_message("Bloqueado: quantidade zero ou índice inválido.");
        }
    }
}
function troca_item(direcao) {
    var inv = obj_game_controller.inventario;
    var total = array_length(inv);
    var indice = obj_game_controller.item_selecionado;

    // Checa se o jogador tem pelo menos UM item REAL (índices 0 a 6)
    var tem_algum_item = false;
    for (var j = 0; j <= 6; j++) {
        if (inv[j].quantidade > 0) {
            tem_algum_item = true;
            break;
        }
    }

    if (!tem_algum_item) {
        show_debug_message("Você não possui itens válidos para venda!");
        // Opcional: força o índice para 0 para não bugar o HUD
        obj_game_controller.item_selecionado = 0;
        return; 
    }

    // Roda o loop buscando apenas itens válidos com quantidade > 0
    repeat(total) {
        indice = (indice + direcao + total) % total;
        // Só aceita se for do índice 0 ao 6 e tiver quantidade
        if (indice >= 0 and indice <= 6 and inv[indice].quantidade > 0) {
            obj_game_controller.item_selecionado = indice;
            return;
        }
    }
}