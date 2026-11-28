if !instance_exists(obj_text_engine){
	var _box = instance_create_depth(48, 208, depth + 1, obj_text_engine);
	_box.text = text[page];
}

t_width += (42 - t_width) * 0.2;
t_height += (7 - t_height) * 0.2;

if (keyboard_check_pressed(vk_space) && page < (page_number - 1)){
	page += 1;
	
	obj_text_engine.t = 0;
	obj_text_engine.text = text[page];
}