function Ataque_Boss_F(_dano_origem) {
    // 1. CHECA SE O BOSS JÁ ESTAVA CARREGANDO
    if (boss_carregando) {
        // ATAQUE ESPECIAL (Dobro do dano e ignora os efeitos negativos por enquanto)
        var dano_duplicado = _dano_origem * 2;
        var dano_final = max(1, dano_duplicado - obj_game_controller.defesa);
        
        obj_game_controller.Vida -= dano_final;
        
        // Avisa o jogo que o ataque aconteceu e reseta o estado de carga
        show_debug_message("O Boss descarregou o ataque devastador!");
        boss_carregando = false;
        enemy_hit_done = true;
        return; // Sai da função aqui para não rodar o código de baixo
    }

    // 2. SE NÃO ESTAVA CARREGANDO, CHECA SE VAI COMEÇAR A CARREGAR
    // Exemplo: 30% de chance de decidir carregar o ataque (ajuste como quiser)
    var chance_carregar = irandom(99);
    if (chance_carregar < 30) {
        boss_carregando = true;
        show_debug_message("O Boss está canalizando energia para o próximo turno...");
        
        // Importante: Dizemos ao jogo que o turno dele acabou (ele usou o turno carregando)
        enemy_hit_done = true; 
        return; // Sai da função
    }

    // 3. LOGICA ANTIGA (Caso ele não decida carregar, age normalmente)
    var tem_efeito = false;

    for (var i = 0; i < array_length(obj_battle_controller.bad_effects); i++) {
        if (obj_battle_controller.bad_effects[i].efeito) {
            tem_efeito = true;
            break;
        }
    }

    var chance_ataque = tem_efeito ? 100 : 70;
    var dado = irandom(99);
    
    if (dado < chance_ataque) {
        var dano_final = max(1, _dano_origem - obj_game_controller.defesa);
        obj_game_controller.Vida -= dano_final;
    }  
    else {
        // Escolhe um efeito aleatório
        var indice_efeito = irandom_range(0, 2);
        var nome_do_status = obj_battle_controller.bad_effects[indice_efeito].nome;

        aplicar_status(nome_do_status, 3);
    }

    enemy_hit_done = true;
}