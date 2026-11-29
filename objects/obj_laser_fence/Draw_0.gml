depth = obj_player.depth + 2;

draw_sprite(spr_bar, 0, bbox_left, bbox_top);
draw_sprite(spr_bar, 0, bbox_right, bbox_top);

depth = obj_player.depth - 2;

draw_sprite(spr_bar, 0, bbox_left, bbox_bottom);
draw_sprite(spr_bar, 0, bbox_right, bbox_bottom);

var _width = bbox_right - bbox_left;
var _height = bbox_top - bbox_bottom;

if (timer mod 2 == 0 && activate){
	for (i = 12; i < _width; i += random_range(16, 32)){
		var _sparkle = instance_create_depth(bbox_left + i, bbox_bottom, obj_player.depth - 2, obj_sparkle_effect);
		_sparkle.image_xscale = random_range(0.5, 2);
		_sparkle.image_yscale = _sparkle.image_xscale; 
		
		_sparkle = instance_create_depth(bbox_left + i, bbox_top, obj_player.depth + 2, obj_sparkle_effect);
		_sparkle.image_xscale = random_range(0.5, 2);
		_sparkle.image_yscale = _sparkle.image_xscale; 
	}
	
	for (i = 0; i > _height; i -= random_range(16, 32)){
		var _sparkle = instance_create_depth(bbox_left, bbox_bottom + i, depth - 2, obj_sparkle_effect);
		_sparkle.image_xscale = random_range(0.5, 2);
		_sparkle.image_yscale = _sparkle.image_xscale; 
		
		_sparkle = instance_create_depth(bbox_right, bbox_bottom + i, depth - 2, obj_sparkle_effect);
		_sparkle.image_xscale = random_range(0.5, 2);
		_sparkle.image_yscale = _sparkle.image_xscale; 
	}
	
	
	
}