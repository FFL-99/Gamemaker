//Faz com que ao pressionar a tecla "Z", tenha uma chance aleátoria de adquirir os seguintes itens, e ele se destrua

if keyboard_check_pressed(ord("Z")) {
    var numero = irandom(100); // randomiza a chance de vir um item, selecionando um número aleátorio entre 0 e 100
    
    if (numero >= 90) {
        // Poção Tudo (10% de chance: 90 a 100)
        obj_game_controller.inventario[2].quantidade += 1;
    } 
    else if (numero >= 50) {
        // Poção Mana (40% de chance: 50 a 89)
        obj_game_controller.inventario[1].quantidade += 1;
    } 
    else {
        // Poção Cura (50% de chance: 0 a 49)
        obj_game_controller.inventario[0].quantidade += 1;
    }
    obj_game_controller.item_cenario[2] = 1;
    instance_destroy();
}