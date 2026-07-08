	if keyboard_check_pressed(vk_right) {
	if escolha = 2 {
		escolha = 0
	} else {
		escolha += 1;
	}
}
if keyboard_check_pressed(vk_left) {
	if escolha = 0 {
		escolha = 2	
	} else {
		escolha -= 1;
	}
}
if keyboard_check_pressed(vk_down) {
	escolha = 3;
}
if keyboard_check_pressed(vk_up) {
	escolha = 0;	
}
if keyboard_check_pressed(vk_enter) {
    if (escolha >= 0 and escolha < array_length(obj_game_controller.inventario)) {
        var item_escolhido = obj_game_controller.inventario[escolha];
        
        // 1. Tenta pegar o preço da struct. Se não existir, usa um valor padrão baseado na escolha!
        var preco_item = 0;
        if (variable_struct_exists(item_escolhido, "preco")) {
            preco_item = item_escolhido.preco;
        } else {
            // TABELA DE PREÇOS DE EMERGÊNCIA (Caso o preço suma da struct)
            if (escolha == 0) preco_item = 5;   // Poção de cura
            else if (escolha == 1) preco_item = 10;  // Poção de mana
            else if (escolha == 2) preco_item = 50;  // Poção de tudo
            else if (escolha == 3) preco_item = 50;  // Esfera de mana
            else if (escolha == 4) preco_item = 50;  // Crystal mágico
            // (Adicione os outros se precisar)
            
            // Injeta o preço de volta na struct para o erro sumir do resto do jogo!
            item_escolhido.preco = preco_item; 
        }
        
        // 2. Executa a compra normalmente
        if (obj_game_controller.money - preco_item) >= 0 {
            obj_game_controller.money -= preco_item;
            item_escolhido.quantidade += 1;
            show_debug_message("COMPRA REPARADA E EXECUTADA! Item: " + item_escolhido.nome);
        } else {
            show_debug_message("Dinheiro insuficiente para pagar " + string(preco_item));
        }
    }
}

