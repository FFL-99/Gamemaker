if (Obj_Item.Item) {

    var inv = obj_game_controller.inventario;
    var i = obj_game_controller.item_selecionado;
	if (inv[i].quantidade > 0) {
    draw_sprite(inv[i].sprite, 0, x, y);
	} else {
		for (var j = 0; j < array_length(inv); j++) {
			if (inv[j].quantidade > 0) {
				obj_game_controller.item_selecionado = j;
				draw_sprite(inv[j].sprite, 0, x, y);
				break;
			}
		}
	}
}