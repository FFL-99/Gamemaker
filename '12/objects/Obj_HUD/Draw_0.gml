//Define a fonte utilizada
draw_set_font(Font1);

//Define a cor da fonte utilizada
draw_set_color(c_black);

//Define a posição que o texto estará
var vx = camera_get_view_x(view_camera[0]);
var vy = camera_get_view_y(view_camera[0]);

//Mostra a vida do jogador
draw_text(vx + 30, vy + 20, "Vida:" + string(obj_game_controller.Vida) + "/" + string(obj_game_controller.Vida_max));

//Mostra a mana do jogador
draw_text(vx + 30, vy + 80, "Mana:" + string(obj_game_controller.Mana) + "/" + string(obj_game_controller.Mana_max));

//Mostra o dinheiro do jogador
draw_text(vx + 30, vy+  140, "Dinheiro:" + string(obj_game_controller.money));

//Mostra o level do jogador
draw_text(vx + 30, vy+  200, "level:" + string(obj_game_controller.level_p + 1));

if instance_exists(obj_game_controller) {
	draw_text(vx + 30, vy + 260, "VSF")	
}