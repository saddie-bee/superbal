if (timer < 120){
	exit;
}

if(char[page] == "image"){
	draw_sprite(text[page], 0, 340, char_y - 44)
	exit;
}

//Character
var _x = 341 + orientation[page] * 235
image_xscale = orientation[page] * 0.3

draw_sprite_ext(char[page], 0, _x, char_y, image_xscale, 0.3, 0, c_white, 1);
draw_sprite_ext(char[page], eyes[page], _x, char_y, image_xscale, 0.3, 0, c_white, 1);
draw_sprite_ext(char[page], mouth[page], _x, char_y, image_xscale, 0.3, 0, c_white, 1);

if (eyebrows[page] != "none"){
	draw_sprite_ext(char[page], eyebrows[page], _x, char_y, image_xscale, 0.3, 0, c_white, 1);
}

draw_sprite_ext(spr_textbox, 0, 24, 228, t_width, t_height, 0, c_white, 1);
