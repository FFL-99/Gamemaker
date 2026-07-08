image_xscale = 1.25;
sprite_index = Spr_Invisible;

if Obj_HUD_Loja.compra == 0 and obj_loja_controller.escolha = 3 {
	Venda();
}

// 3. LOGICA DE VISIBILIDADE (Sumiço)
var inv = obj_game_controller.inventario;
var indice = obj_game_controller.item_selecionado;

// Criamos uma variável para checar se existe pelo menos 1 item no inventário
var tem_algum_item = false;
for (var i = 0; i < array_length(inv); i++) {
    if (inv[i].quantidade > 0) {
        tem_algum_item = true;
        break;
    }
}

// 4. Definir Visual

if (inv[indice].quantidade > 0) {
    sprite_index = inv[indice].sprite;
} else {
    sprite_index = Spr_Invisible;
}