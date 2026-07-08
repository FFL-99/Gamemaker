if (obj_game_controller.money - preco) >= 0 {
	obj_game_controller.inventario[id_item].quantidade += compra
	obj_game_controller.money -= preco;
}