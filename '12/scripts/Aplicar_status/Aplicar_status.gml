function aplicar_status(_nome_status, _duracao) {
    with(obj_battle_controller) {
        for (var i = 0; i < array_length(bad_effects); i++) {
            var _eff = bad_effects[i];
            
            if (_eff.nome == _nome_status) {
                // Se o efeito já está ativo, apenas renovamos a duração
                _eff.efeito = true;
                _eff.duracao = _duracao;
                
                // Aplicação imediata exclusiva para o status "Fraco"
                if (_nome_status == "Fraco" && !_eff.aplicado) {
                    _eff.valor_reduzido_geral = (obj_game_controller.dano / 2) + 1;
                    _eff.valor_reduzido_arma = (obj_game_controller.arma_Dano / 2) + 1;
                    
                    obj_game_controller.dano -= _eff.valor_reduzido_geral;
                    obj_game_controller.arma_Dano -= _eff.valor_reduzido_arma;
                    
                    _eff.aplicado = true;
                }
                break;
            }
        }
    }
}