if (cooldown == 0 && place_meeting(x, y, obj_player)){
	var _sin = dsin(90 + point_direction(x, y, obj_player.record_pos[1], obj_player.record_pos[2]));
	var _cos = dcos(90 + point_direction(x, y, obj_player.record_pos[1], obj_player.record_pos[2]));
	
	obj_player.x_speed = 4 * _sin;
	obj_player.y_speed = 4 * _cos;
	
	instance_create_depth(x + 8 *_sin, y + 8 *_cos, (obj_player.depth + depth) * 0.5, obj_hit_effect);

	cooldown = 16;
	
	if (hit_cooldown == 0 && abs(obj_player._dist) > 4){
		x_speed *= 2 * obj_player._dist * _sin
		y_speed *= 2 * obj_player._dist * _cos
		hit_cooldown = 16;
		
		obj_player.camera_shake = abs(obj_player._dist);
	}
}

cooldown = max(0, cooldown - 1);
