function Troca_armadura() {

    var vx = camera_get_view_x(view_camera[0]);
    var vy = camera_get_view_y(view_camera[0]);

    // monta lista
    armaduras_visiveis = [];

    for (var i = 0; i < array_length(obj_game_controller.armadura); i++) {

        var tem = false;

        if (i == 0) tem = true;
        if (i == 1 && obj_game_controller.inventario[Itens.manto_sombrio].quantidade > 0) tem = true;
        if (i == 2 && obj_game_controller.inventario[Itens.manto_trevas].quantidade > 0) tem = true;

        if (tem) array_push(armaduras_visiveis, i);
    }

    if (array_length(armaduras_visiveis) == 0) exit;

    opcao_armadura = clamp(opcao_armadura, 0, array_length(armaduras_visiveis) - 1);

    var indice_real = armaduras_visiveis[opcao_armadura];
    var nome = obj_game_controller.armadura[indice_real].nome;

	if troca_armadura == 1 {
    draw_text(vx + 900, vy + 470, "> " + nome);
	}

    // navegação
    if (keyboard_check_pressed(ord("S"))) {
        opcao_armadura = (opcao_armadura + 1) mod array_length(armaduras_visiveis);
    }

    if (keyboard_check_pressed(ord("W"))) {
        opcao_armadura--;
        if (opcao_armadura < 0) opcao_armadura = array_length(armaduras_visiveis) - 1;
    }

    // confirmar troca
    if (keyboard_check_pressed(vk_enter)) {

        var nova_armadura = indice_real;
        var antiga_armadura = obj_game_controller.armadura_atual;

        if (nova_armadura != antiga_armadura) {

            // devolve antiga
			if (antiga_armadura == 1) {
				obj_game_controller.inventario[Itens.manto_sombrio].quantidade += 1;
				obj_game_controller.defesa -= 3;
			}
			if (antiga_armadura == 2) {
				obj_game_controller.inventario[Itens.manto_trevas].quantidade += 1;
				obj_game_controller.defesa -= 5;
			}

			// equipa nova
			if (nova_armadura == 1 && obj_game_controller.inventario[Itens.manto_sombrio].quantidade > 0) {
				obj_game_controller.inventario[Itens.manto_sombrio].quantidade -= 1;
				obj_game_controller.defesa += 3;
			}
			if (nova_armadura == 2 && obj_game_controller.inventario[Itens.manto_trevas].quantidade > 0) {
				obj_game_controller.inventario[Itens.manto_trevas].quantidade -= 1;
				obj_game_controller.defesa += 5;
			}


            obj_game_controller.armadura_atual = nova_armadura;
        }

        troca_armadura = 0;
		opcao_armadura = 0;
		armaduras_visiveis = [];
    }
}