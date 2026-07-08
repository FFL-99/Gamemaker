//Faz com que ao pressionar a tecla "Z", tenha uma chance aleátoria de adquirir os seguintes itens, e ele se destrua

if keyboard_check_pressed(ord("Z")) {
	obj_game_controller.item_cenario[4] = 1
    obj_game_controller.inventario[esfera_mana].quantidade = 1;
    instance_destroy();
}