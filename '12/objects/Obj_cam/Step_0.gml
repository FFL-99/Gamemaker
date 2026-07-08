if (instance_exists(Obj_Player)) {

    var w = 1366;
    var h = 768;

    var tx = Obj_Player.x - w / 2;
    var ty = Obj_Player.y - h / 2;

    tx = clamp(tx, 0, room_width - w);
    ty = clamp(ty, 0, room_height - h);

    camera_set_view_pos(cam, tx, ty);
}