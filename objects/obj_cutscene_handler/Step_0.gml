timer += 1;
if (finished){
	if (timer > 16){
		room_goto(Room1);
	}
	
	exit;
}


if (timer < 120){
	exit;
}

if !instance_exists(obj_text_engine){
	var _box = instance_create_depth(48, 240, depth + 1, obj_text_engine);
	_box.text = text[page];
}

t_width += (42 - t_width) * 0.2;
t_height += (7 - t_height) * 0.2;

if (keyboard_check_pressed(vk_space)){
	if (page < (page_number - 1)){
		page += 1;
	
		obj_text_engine.t = 0;
		if (char[page] != "image"){
			obj_text_engine.text = text[page];
		} else {
			obj_text_engine.text = "";
		}
		char_y += 16;
	} else {
		finished = true;
		timer = 0;
		obj_ripple_transition.x = -1760;
	}
}

char_y += (224 - char_y) * 0.2;


