// --- CONFIGURAÇÃO INICIAL ---
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_black); // Garante que o texto não herde cores de outros objetos

var vx = camera_get_view_x(view_camera[0]);
var vy = camera_get_view_y(view_camera[0]);
var inventario = obj_game_controller.inventario;

// --- EXIBIÇÃO DE STATUS ---
draw_text(vx + 30, vy + 20, "STATUS");
draw_text(vx + 30, vy + 70,  "Vida:" + string(obj_game_controller.Vida) + "/" + string(obj_game_controller.Vida_max));
draw_text(vx + 30, vy + 120, "Mana:" + string(obj_game_controller.Mana) + "/" + string(obj_game_controller.Mana_max));
draw_text(vx + 30, vy + 170, "Dinheiro:" + string(obj_game_controller.money));
draw_text(vx + 30, vy + 220, "Level:" + string(obj_game_controller.level_p + 1));
draw_text(vx + 30, vy + 270, "Exp:" + string(round(obj_game_controller.exp_player)) + "/" + string(round(obj_game_controller.exp_necessario)));

// --- EXIBIÇÃO DO INVENTÁRIO ---
draw_text(vx + 30, vy + 370, "INVENTÁRIO");

var spacing = 50; // Espaçamento vertical entre os itens
var start_y = vy + 420;

// Percorre a array de inventário automaticamente
if (is_array(inventario)) {
	var _size = array_length(inventario);
    for (var i = 0; i < _size; i++) {
        // Só desenha se o item existir (evita erro de index fora de alcance) // Mantendo o limite que você usou, ou use array_length total
            var item_nome = inventario[i].nome;
            var item_qtd  = string(inventario[i].quantidade);
            
            draw_text(vx + 30, start_y + (i * spacing), item_nome + ":" + item_qtd);
    }
}

if selecionado == 0 {
	draw_text(vx + 500, vy + 420, "> Equipar arma");
	draw_text(vx + 500, vy + 470, "Equipar armadura");
} else {
	draw_text(vx + 500, vy + 420, "Equipar arma");
	draw_text(vx + 500, vy + 470, "> Equipar armadura");
}
var _indice_arma = obj_game_controller.arma_atual;
var _nome_arma = "Desconhecido";

if (_indice_arma >= 0 && _indice_arma < array_length(obj_game_controller.armas)) {
    var _arma_struct = obj_game_controller.armas[_indice_arma];
    if (variable_instance_exists(_arma_struct, "nome") || variable_struct_exists(_arma_struct, "nome")) {
        _nome_arma = _arma_struct.nome;
	}
}
var _valor_bonus = obj_game_controller.arma_Dano;
var _texto_prefixo = "Arma: " + string(_nome_arma) + " (";

// 1. Desenha a primeira parte (Branco)
draw_set_colour(c_black);
draw_text(vx + 600, vy + 70, _texto_prefixo);

// 2. Calcula a largura do que já foi desenhado para saber onde colocar o número
var _largura_total = string_width(_texto_prefixo);

// 3. Muda para Verde e desenha o número
if _valor_bonus > 0 && _valor_bonus < 4 {
	draw_set_colour(c_green);
} else if _valor_bonus > 4 && _valor_bonus < 9 {
	draw_set_colour(c_blue)	
}
draw_text(vx + 600 + _largura_total, vy + 70, "+" + string(_valor_bonus));

// 4. Calcula a largura do número para desenhar o fecho ")"
var _largura_numero = string_width("+" + string(_valor_bonus));

// 5. Volta para Branco e desenha o resto
draw_set_colour(c_black);
draw_text(vx + 600 + _largura_total + _largura_numero, vy + 70, ")");

// --- SISTEMA DE TROCA DE ARMA ---

if (troca_arma == 1) {
	Troca_arma();	
}

var _indice_armadura = obj_game_controller.armadura_atual;
var _nome_armadura = "Desconhecido";

if (_indice_armadura >= 0 && _indice_armadura < array_length(obj_game_controller.armadura)) {
    var _armadura_struct = obj_game_controller.armadura[_indice_armadura];
    if (variable_instance_exists(_armadura_struct, "nome") || variable_struct_exists(_armadura_struct, "nome")) {
        _nome_armadura = _armadura_struct.nome;
	}
}

var _valor_bonus_2 = obj_game_controller.defesa;
var _texto_prefixo_2 = "Armadura: " + string(_nome_armadura) + " (";

// 1. Desenha a primeira parte (Branco)
draw_set_colour(c_black);
draw_text(vx + 600, vy + 120, _texto_prefixo_2);

// 2. Calcula a largura do que já foi desenhado para saber onde colocar o número
var _largura_total_2 = string_width(_texto_prefixo_2);

// 3. Muda para Verde e desenha o número
if _valor_bonus_2 > 0 && _valor_bonus_2 < 4 {
	draw_set_colour(c_green);
} else if _valor_bonus_2 > 4 && _valor_bonus_2 < 9 {
	draw_set_colour(c_blue)	
}
draw_text(vx + 600 + _largura_total_2, vy + 120, "+" + string(_valor_bonus_2));

// 4. Calcula a largura do número para desenhar o fecho ")"
var _largura_numero_2 = string_width("+" + string(_valor_bonus));

// 5. Volta para Branco e desenha o resto
draw_set_colour(c_black);
draw_text(vx + 600 + _largura_total_2 + _largura_numero_2, vy + 120, ")");
draw_text(vx + 600, vy + 20, "Equipamentos: ");

// --- SISTEMA DE TROCA DE ARMA ---

if (troca_armadura == 1) {
	Troca_armadura();
}

if (keyboard_check_pressed(ord("E")) && troca_armadura == 0 and troca_arma == 0) {
    if (selecionado == 0) {
        troca_arma = 1;
        opcao_arma = 0;
    }
    else if (selecionado == 1) {
        troca_armadura = 1;
        opcao_armadura = 0;
    }
}
else if (keyboard_check_pressed(ord("E"))) {
	troca_arma = 0;
	troca_armadura = 0;
}

if (troca_arma == 0 && troca_armadura == 0) {
    if (keyboard_check_pressed(ord("S")) && selecionado == 0) {
        selecionado = 1;
    }
    if (keyboard_check_pressed(ord("W")) && selecionado == 1) {
        selecionado = 0;
    }
}