draw_sprite(spr_logo_bg, 0, x, y);
draw_sprite(spr_logo, 0, x, fakey);
draw_sprite(spr_chars, 0, 463, fakey);


y += (236 + dsin(timer - 45) * 8 - y) * 0.05;
fakey += (236 + dsin(timer) * 8 - fakey) * 0.05;
char_y += (242 + dsin(timer) * 8 - char_y) * 0.05;

timer += 1;

if (start == 0 && keyboard_check_pressed(vk_space)){
	start = 1;
}

if (start > 0){
	start += 1;
}

if (start < 16){
	obj_ripple_transition.x = -1760;
}

if (start > 32){
	room_goto(Cutscene_1);
}