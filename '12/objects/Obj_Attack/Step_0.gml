if (instance_exists(obj_battle_controller)) {
    if (obj_battle_controller.menu_select == 1) {
        sprite_index = Spr_Attack_Selected;
    } else {
        sprite_index = Spr_Attack;
    }
}