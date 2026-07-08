if (instance_number(obj_game_controller) > 1) {
    instance_destroy();
    exit;
}
saida = false;
target_x = 0;
target_y = 0;
Vida = 100;
Mana = 100;
Vida_max = 100;
Mana_max = 100;
money = 50;
posicao_x = 352;
posicao_y = 480;
posicao_x_room = 0;
posicao_y_room = 0;
run_battle = 0;
run = 0;
Parar = 0;
exp_player = 0;
exp_necessario = 50;
level_p = 0;
sala_anterior = 0;
sala_retorno = -1;
deve_retornar = false;
battle_lock = false;
arma_Dano = 0;
attack_mode = 0;
defesa = 0;
inimigo_morte = 0;
inimigo_vida = 0;
dano = 6;
boss = [
		{nome: "boss1", derrota: false},
		{nome: "boss2", derrota: false},
		{nome: "boss3", derrota: false},
		{nome: "boss4", derrota: false}
	];
inimigo_invulneravel = 0;
inimigo = 0;
menu_aberto = false;
armas = [
		{ nome: "maos" },
		{ nome: "esfera de mana" },
		{ nome: "crystal magico" }
	]; 
arma_atual = 0;
armadura = [
		{ nome: "nada" },
		{ nome: "manto sombrio" },
		{ nome: "manto das trevas" },
	]; 
armadura_atual = 0;
item_cenario = ["nulo", "caixa1","caixa2","caixa3","machado","armadura_de_ferro"];
enum Itens {
	Pocao_cura,
	Pocao_mana,
	Pocao_tudo,
	esfera_mana,
	crystal_magico,
	manto_sombrio,
	manto_trevas,
	nulo,
}
inventario = [
			{ nome: "poção de cura", quantidade: 0, sprite: Spr_pocao_cura, preco: 5 },
			{ nome: "poção de mana", quantidade: 0, sprite: Spr_pocao_mana, preco: 10 },
			{ nome: "poção de cura tudo", quantidade: 0, sprite: Spr_pocao_tudo, preco: 50 },
			{ nome: "esfera de mana", quantidade: 0, sprite: Spr_machado, preco: 50 },
			{ nome: "crystal magico", quantidade: 0, sprite: Spr_machado, preco: 50 },
			{ nome: "manto sombrio", quantidade: 0, sprite: Spr_machado, preco: 0 },
			{ nome: "manto das trevas", quantidade: 0, sprite: Spr_machado, preco: 0 },
			{ nome: "nulo", quantidade: 1, sprite: Spr_Invisible, preco: 0 },
		];
item_selecionado = 0;
randomise();
window_set_cursor(cr_none);
window_set_fullscreen(false);