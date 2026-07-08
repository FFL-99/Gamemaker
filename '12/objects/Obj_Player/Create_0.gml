Wspeed = 0;
Hspeed = 0;
vel = 0;
image_xscale = 2;
image_yscale = 2;
batalhar = 1;
enemy_touch = 0;
parar = 0;
voltou = 0;
if (obj_game_controller.battle_lock == true) {
    x = obj_game_controller.posicao_x;	
    y = obj_game_controller.posicao_y;
	alarm_set(0, 200)
}