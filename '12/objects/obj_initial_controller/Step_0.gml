if selecao < 3 && selecao >= 0 {
	if keyboard_check_pressed(ord("S")) {
		selecao += 1;	
	}
	if keyboard_check_pressed(ord("W")) {
		selecao -= 1;	
	}
} else if selecao >= 3 {
	selecao = 0;	
} else {
	selecao = 2;	
}