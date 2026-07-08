menu_select = 0;
attack_confirmed = false;
battle_state = 0;
action_type = 0
duracao = 0;
dano_efetivado = false;
exp_anterior = 0;
money_temporario = 0;
bad_effects = [
    { nome: "Envenenado",     efeito: false, duracao: 0, dano: 10, },
    { nome: "Paralisado",  efeito: false, duracao: 0,},
    { nome: "Fraco", efeito: false, duracao: 0, aplicado: false, valor_reduzido_arma: 0, valor_reduzido_geral: 0 }
];

turno_processado = false;