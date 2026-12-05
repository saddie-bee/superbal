gpu_set_blendmode_ext(bm_dest_colour, bm_inv_src_alpha);
depth -= 2;
draw_sprite_ext(sprite_index, 1, x, y + sprite_height - 32, 1, -0.5, 0, c_black, 0.5);
gpu_set_blendmode(bm_normal);

depth += 2;


shader_set(shd_brightness);
shader_set_uniform_f(u_brightness, brightness_val);

draw_sprite(spr_pin_enemy, abs((_dir / 22.5) mod 16), x, y - z);

shader_reset();



//after images

//if (ds_list_size(pos_record) >= 32){
//	for (var i = 32; i > 0; i -= 4){
//		var _list_length = ds_list_size(pos_record);
//		draw_sprite_ext(spr_pin_enemy, abs((ds_list_find_value(pos_record, i - 1) / 22.5) mod 16), ds_list_find_value(pos_record, i - 3), ds_list_find_value(pos_record, i - 2) - z, 1, 1, 0, c_white, 1 - 0.03125 * (32 + i));
//	}
//}
