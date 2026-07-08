function Troca_arma() {

    var vx = camera_get_view_x(view_camera[0]);
    var vy = camera_get_view_y(view_camera[0]);

    // monta lista
    armas_visiveis = [];

    for (var i = 0; i < array_length(obj_game_controller.armas); i++) {

        var tem = false;

        if (i == 0) tem = true;
        if (i == 1 && obj_game_controller.inventario[Itens.esfera_mana].quantidade > 0) tem = true;
        if (i == 2 && obj_game_controller.inventario[Itens.crystal_magico].quantidade > 0) tem = true;

        if (tem) array_push(armas_visiveis, i);
    }

    if (array_length(armas_visiveis) == 0) exit;

    opcao_arma = clamp(opcao_arma, 0, array_length(armas_visiveis) - 1);

    var indice_real = armas_visiveis[opcao_arma];
    var nome = obj_game_controller.armas[indice_real].nome;

	if troca_arma == 1 {
    draw_text(vx + 800, vy + 420, "> " + nome);
	}

    // navegação
    if (keyboard_check_pressed(ord("S"))) {
        opcao_arma = (opcao_arma + 1) mod array_length(armas_visiveis);
    }

    if (keyboard_check_pressed(ord("W"))) {
        opcao_arma--;
        if (opcao_arma < 0) opcao_arma = array_length(armas_visiveis) - 1;
    }

    // confirmar troca
    if (keyboard_check_pressed(vk_enter)) {

        var nova_arma = indice_real;
        var antiga_arma = obj_game_controller.arma_atual;

        if (nova_arma != antiga_arma) {

            // devolve antiga
            if (antiga_arma == 1) {
                obj_game_controller.inventario[Itens.esfera_mana].quantidade += 1;
                obj_game_controller.arma_Dano -= 3;
            }
            else if (antiga_arma == 2) {
                obj_game_controller.inventario[Itens.crystal_magico].quantidade += 1;
                obj_game_controller.arma_Dano -= 5;
            }

            // equipa nova
            if (nova_arma == 1 && obj_game_controller.inventario[Itens.esfera_mana].quantidade > 0) {
                obj_game_controller.inventario[Itens.esfera_mana].quantidade -= 1;
                obj_game_controller.arma_Dano += 3;
            }
            else if (nova_arma == 2 && obj_game_controller.inventario[Itens.crystal_magico].quantidade > 0) {
                obj_game_controller.inventario[Itens.crystal_magico].quantidade -= 1;
                obj_game_controller.arma_Dano += 5;
            }

            obj_game_controller.arma_atual = nova_arma;
        }

        troca_arma = 0;
		opcao_arma = 0;
		armas_visiveis = [];
    }
}