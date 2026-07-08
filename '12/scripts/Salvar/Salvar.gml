function Salvar(){
    // Ensure the instance is found correctly
    var variavel = instance_find(obj_game_controller, 0);
    
    if (variavel == noone) {
        show_debug_message("Erro: obj_game_controller não encontrado para salvar.");
        return;
    }

    var data = {
        mana: variavel.Mana,
        mana_max: variavel.Mana_max,
        vida: variavel.Vida,
        vida_max: variavel.Vida_max,
        posicao_x: variavel.posicao_x,
        posicao_y: variavel.posicao_y,
        posicao_x_room: variavel.posicao_x_room,
        posicao_y_room: variavel.posicao_y_room,
        sala: room_get_name(room),
		sala_anterior: room_get_name(variavel.sala_anterior),
		sala_retorno: room_get_name(variavel.sala_retorno),
        money: variavel.money,
        exp_p: variavel.exp_player,
        exp_n: variavel.exp_necessario,
        level_p: variavel.level_p,
        defesa: variavel.defesa,
        dano: variavel.dano,
        arma_dano: variavel.arma_Dano,
        arma_atual: variavel.arma_atual,
        armadura_atual: variavel.armadura_atual,
        arma: variavel.armas, 
        armadura: variavel.armadura,
        inventory: variavel.inventario
    };
    
    var _string_json = json_stringify(data);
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
var _file = file_text_open_write(_caminho_completo);
if (_file != -1) {
    file_text_write_string(_file, _string_json);
    file_text_close(_file);
    show_debug_message("💾 Salvo com sucesso em: " + _caminho_completo);
} else {
    show_debug_message("❌ Erro ao abrir arquivo para escrita em: " + string(_caminho_completo));
}
}