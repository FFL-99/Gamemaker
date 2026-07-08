//Mostra a vida do jogador
draw_text(222, 239, "Preço:5");

//Mostra a mana do jogador
draw_text(605, 239, "Preço:10");

//Mostra o dinheiro do jogador
draw_text(990, 239, "Preço:50");

//Mostra o level do jogador
draw_text(30, 20, "Loja");

var vx = camera_get_view_x(view_camera[0]);
var vy = camera_get_view_y(view_camera[0]);

draw_text(vx + 30, vy+  520, "Dinheiro:" + string(obj_game_controller.money));
draw_text(vx + 30, vy + 570, "poções de vida: " + string(obj_game_controller.inventario[0].quantidade));
draw_text(vx + 30, vy + 620, "poções de mana: " + string(obj_game_controller.inventario[1].quantidade));
draw_text(vx + 30, vy + 670, "poções de tudo: " + string(obj_game_controller.inventario[2].quantidade));

draw_text(vx + 992, vy + 526, "Venda")

var id_sel = obj_game_controller.item_selecionado;
if (id_sel >= 0 and id_sel < array_length(obj_game_controller.inventario)) {
    var item_sel = obj_game_controller.inventario[id_sel];
    if (variable_struct_exists(item_sel, "preco")) {
        draw_text(vx + 1152, vy + 576, string(round(item_sel.preco / 2)));
    } else {
        draw_text(vx + 1152, vy + 576, "0");
    }
}

var loja = obj_loja_controller

draw_text(345, 45, "Qual voce deseja comprar?");
	if loja.escolha == 0 {
		draw_text(vx + 224, 142, "\\./");
	}
	else if loja.escolha == 1 {
		draw_text(vx + 608, 142, "\\./");
	}
	else if loja.escolha == 2 {
		draw_text(vx + 992, 142, "\\./");
	}