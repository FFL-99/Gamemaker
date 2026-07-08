// Draw Event: Obj_HUD
draw_set_font(Font1);
draw_set_color(c_black);

// Position coordinates
var _x = 517;
var _y_title = 370;
var _y_yes = 420;
var _y_no = 470;

if Obj_salvar.salvo == true {
	draw_text(_x, _y_title, "Jogo salvo");
	if alarme == 1 {
		alarm_set(0, 30);
		alarme = 0;
	}
}

if (selecao == 1) {
    draw_text(_x, _y_title, "Você deseja sair?");    
    draw_text(_x, _y_yes, "> Sim");    
    draw_text(_x, _y_no, "Não");
} 
else if (selecao == 2) {
    draw_text(_x, _y_title, "Você deseja sair?");    
    draw_text(_x, _y_yes, "Sim");    
    draw_text(_x, _y_no, "> Não");
}
else if (selecao == 3) {
    draw_text(_x, _y_title, "Você deseja salvar?");    
    draw_text(_x, _y_yes, "> Sim");    
    draw_text(_x, _y_no, "Não");
} 
else if (selecao == 4) {
    draw_text(_x, _y_title, "Você deseja salvar?");    
    draw_text(_x, _y_yes, "Sim");    
    draw_text(_x, _y_no, "> Não");
}