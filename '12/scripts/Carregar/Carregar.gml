function Carregar(){
	var _caminho_completo = "";
var _salvo_no_pendrive = false;

var _letras_windows = ["D", "E", "F", "G"];
for (var i = 0; i < array_length(_letras_windows); i++) {
    var _pasta_teste = _letras_windows[i] + ":/TCC/'12/Save";
    if (directory_exists(_pasta_teste)) {
        _caminho_completo = _pasta_teste + "/save.json";
        _salvo_no_pendrive = true;
        break;
    }
}

if (!_salvo_no_pendrive) {
    var _user_linux = environment_get_variable("USER");
    
    if (_user_linux != "") {
        var _drive_wine = "Z:/run/media/" + _user_linux + "/FABF-DD45";
        
        if (directory_exists(_drive_wine)) {
            var _pasta_tcc  = _drive_wine + "/TCC";
            var _pasta_ano  = _pasta_tcc + "/'12";
            var _pasta_save = _pasta_ano + "/Save";
            
            if (!directory_exists(_pasta_tcc))  directory_create(_pasta_tcc);
            if (!directory_exists(_pasta_ano))  directory_create(_pasta_ano);
            if (!directory_exists(_pasta_save)) directory_create(_pasta_save);
            
            _caminho_completo = _pasta_save + "/save.json";
            _salvo_no_pendrive = true;
        }
    }
}


if (!_salvo_no_pendrive) {
    _caminho_completo = game_save_id + "save.json"; 
}

    if (file_exists(_caminho_completo)) {
        var _file = file_text_open_read(_caminho_completo);
        var _json_string = "";
        while (!file_text_eof(_file)) {
            _json_string += file_text_read_string(_file);
            file_text_readln(_file);
        }
        file_text_close(_file);
        var _data = json_parse(_json_string);
        if (!instance_exists(obj_game_controller)) {
            instance_create_depth(0, 0, 0, obj_game_controller);
        }
        var variavel = instance_find(obj_game_controller, 0);
		
		
        if (instance_exists(variavel)) {
            variavel.Mana = _data.mana;
            variavel.Mana_max = _data.mana_max;
            variavel.Vida = _data.vida;
            variavel.Vida_max = _data.vida_max;
            variavel.posicao_x = _data.posicao_x;
            variavel.posicao_y = _data.posicao_y;
            variavel.posicao_x_room = _data.posicao_x_room;
            variavel.posicao_y_room = _data.posicao_y_room;
            variavel.money = _data.money;
            variavel.exp_player = _data.exp_p;
            variavel.exp_necessario = _data.exp_n;
            variavel.level_p = _data.level_p;
            variavel.defesa = _data.defesa;
            variavel.dano = _data.dano;
            variavel.arma_Dano = _data.arma_dano;
            variavel.arma_atual = _data.arma_atual;
            variavel.armadura_atual = _data.armadura_atual;
            variavel.armas = _data.arma;
            variavel.armadura = _data.armadura;
            variavel.inventario = _data.inventory;
			variavel.sala_anterior = asset_get_index(_data.sala_anterior);
			variavel.sala_retorno = asset_get_index(_data.sala_retorno);

            var _sala_index = asset_get_index(_data.sala);
            if (room_exists(_sala_index)) {
                room_goto(_sala_index);
            show_debug_message("Jogo Carregado com Sucesso!");
			} else {
				show_debug_message("ERRO: Objeto controlador não pôde ser encontrado ou criado.");		
			}
		}
	}
}