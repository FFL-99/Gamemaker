escolha = 0;

if (instance_exists(obj_game_controller)) {
	obj_game_controller.menu_aberto = true;
} else {
    show_debug_message("Game Controller not found yet!");
}