//Define a fonte utilizada
draw_set_font(Font2);

//Define a cor da fonte utilizada
draw_set_color(c_white);

//Define a posição que o texto estará
var vx = camera_get_view_x(view_camera[0]);
var vy = camera_get_view_y(view_camera[0]);

//Mostra a vida do jogador
draw_text(vx + 500, vy + 20, "Você morreu");

//Mostra a mana do jogador
draw_text(vx + 450, vy + 650, "Quer continuar?");