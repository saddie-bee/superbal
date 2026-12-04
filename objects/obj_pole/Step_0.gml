if (cooldown == 0 && place_meeting(x, y, obj_player)){
	
	var _sin = dsin(90 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	var _cos = dcos(-90 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	
	if (obj_player.y < y){
		_cos = dcos(90 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	}
	
	obj_player.x_speed = 8 * _sin 
	
	if (obj_player.y > y){
		obj_player.y_speed = -8 * _cos
	} else {
		obj_player.y_speed = 8 * _cos 
	}
	obj_player.knocked_back = 16;
	
	instance_create_depth(x + 8 *_sin, y + 8 *_cos, (obj_player.depth + depth) * 0.5, obj_hit_effect);

	cooldown = 16;
}

cooldown = max(0, cooldown - 1);
