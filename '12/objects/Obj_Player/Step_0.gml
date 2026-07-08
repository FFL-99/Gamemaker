//Define com que quando você pressione a tecla ESCAPE, o jogo vá para a tela de menu
if keyboard_check_pressed(vk_escape) {
    obj_game_controller.posicao_x_room = x;
    obj_game_controller.posicao_y_room = y;
    obj_game_controller.sala_anterior = room;
    obj_game_controller.deve_retornar = true; 
    room_goto(Menu);
}
if keyboard_check_pressed(vk_f9) {
	Carregar();	
}

if voltou == 1 {
x = obj_game_controller.posicao_x;
y = obj_game_controller.posicao_y;
voltou = 0;
}

//Faz com que quando o jogador voltar da batalha ele reapareça na mesma posição, e não comece outra batalha instantaneamente

//Define se o jogador está correndo ou andando
vel = (obj_game_controller.run) ? 20 : 5;

//Define a direção do jogador
_left = keyboard_check(ord("A")) or keyboard_check(vk_left);
_right = keyboard_check(ord("D")) or keyboard_check(vk_right);
_up = keyboard_check(ord("W")) or keyboard_check(vk_up);
_down = keyboard_check(ord("S")) or keyboard_check(vk_down);

//Faz com que se o jogador pressionar a seta para direita, ou a tecla D, o personagem vire para direita
if (_right) {
    sprite_index = Spr_Player_right;
}

//Faz com que se o jogador pressionar a seta para esquerda, ou a tecla A, o personagem vire para esquerda
else if (_left) {
    sprite_index = Spr_Player_left;
}

//Faz com que se o jogador pressionar a seta para baixo, ou a tecla S, o personagem vire para baixo
else if (_down) {
    sprite_index = Spr_Player;
}

//Faz com que se o jogador pressionar a seta para cima, ou a tecla W, o personagem vire para cima
else if (_up) {
    sprite_index = Spr_Player_up;
}

//Define a movimentação do jogador
Wspeed = (_right - _left) * vel
Hspeed = (_down - _up) * vel
x += Wspeed;
y += Hspeed;

//Faz com que quando o jogador pressione a tecla SHIFT, o player troque entre o estado de correr e andar
if keyboard_check_pressed(vk_shift) || keyboard_check_pressed(vk_rshift)
{
    obj_game_controller.run = !obj_game_controller.run;
}

//Faz com que caso o jogador atinja o exp necessario, ele upe de nivel, resete o exp e vá a tela de upar nível
if (obj_game_controller.exp_player >= obj_game_controller.exp_necessario) {
    obj_game_controller.level_p += 1;
    obj_game_controller.exp_player -= obj_game_controller.exp_necessario;
    obj_game_controller.exp_necessario = (obj_game_controller.exp_necessario * 20) / 13;
    obj_game_controller.posicao_x_room = x;
    obj_game_controller.posicao_y_room = y;
    obj_game_controller.sala_anterior = room;
    obj_game_controller.deve_retornar = true; 
    room_goto(Upar);
    exit;
} 