// 1. Mover o botão
x = (Obj_Item.x - 128);
y = (Obj_Item.y);
image_xscale = 1.25;
sprite_index = Spr_pocao_cura;

// 2. Rodar lógica
if (Obj_Player_Battle.battle_state == 0) {
    Uso_itens();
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
if (
    Obj_Magic.Ataque == 1 ||
    Obj_Attack.Ataque == 1 ||
    !tem_algum_item ||
    obj_battle_controller.menu_select != 3
) {
    sprite_index = Spr_Invisible;
} else if (inv[indice].quantidade > 0) {
    sprite_index = inv[indice].sprite;
} else {
    sprite_index = Spr_Invisible;
}