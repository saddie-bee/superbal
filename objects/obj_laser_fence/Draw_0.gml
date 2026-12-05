depth = obj_player.depth + 2;

draw_sprite(spr_bar, 0, bbox_left, bbox_top);
draw_sprite(spr_bar, 0, bbox_right, bbox_top);

depth = obj_player.depth - 2;

draw_sprite(spr_bar, 0, bbox_left, bbox_bottom);
draw_sprite(spr_bar, 0, bbox_right, bbox_bottom);

var _width = bbox_right - bbox_left;
var _height = bbox_top - bbox_bottom;

if (activate){
	gpu_set_blendmode(bm_max);
	
	for (i = 12; i < _width; i += random_range(16, 32)){
		draw_sprite_ext(spr_sparkle_effect, random_range(3, 4), bbox_left + i, bbox_bottom,  random_range(0.5, 2),  random_range(0.5, 2), 0, c_white, 1);
		draw_sprite_ext(spr_sparkle_effect, random_range(3, 4), bbox_left + i, bbox_top,  random_range(0.5, 2),  random_range(0.5, 2), 0, c_white, 1);
	}
	
	for (i = 0; i > _height; i -= random_range(16, 32)){
		draw_sprite_ext(spr_sparkle_effect, random_range(3, 4), bbox_left, bbox_bottom + i,  random_range(0.5, 2),  random_range(0.5, 2), 0, c_white, 1);
		draw_sprite_ext(spr_sparkle_effect, random_range(3, 4), bbox_right, bbox_bottom + i,  random_range(0.5, 2),  random_range(0.5, 2), 0, c_white, 1);
	}
	
	gpu_set_blendmode(bm_normal);
	
}