function Ataque_Inimigo(_dano_origem) {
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

        // CHAMA A FUNÇÃO E PRONTO!
        aplicar_status(nome_do_status, 3);
    }

    enemy_hit_done = true;
}