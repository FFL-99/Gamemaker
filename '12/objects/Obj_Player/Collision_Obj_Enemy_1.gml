if (obj_game_controller.battle_lock == false) {

    var roll = irandom_range(0, 100);

    if (roll <= 40) {
        obj_game_controller.posicao_x = Obj_Player.x;
        obj_game_controller.posicao_y = Obj_Player.y;
        obj_game_controller.sala_anterior = room;
        obj_game_controller.inimigo = 1;

        obj_game_controller.battle_lock = true;

        room_goto(Battle);
    }
    else if (roll < 80) {
        obj_game_controller.posicao_x = Obj_Player.x;
        obj_game_controller.posicao_y = Obj_Player.y;
        obj_game_controller.sala_anterior = room;
        obj_game_controller.inimigo = 2;

        obj_game_controller.battle_lock = true;

        room_goto(Battle);
    }
    else {
        if (parar == 0) {
            Obj_HUD.numero = irandom_range(0, 100);
            parar = 1;
            alarm_set(1, 120);
        }
    }
}