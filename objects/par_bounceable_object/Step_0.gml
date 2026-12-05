if (cooldown == 0 && place_meeting(x, y, obj_player)){
	
	audio_sound_pitch(sfx_hit, random_range(0.75, 1.5));
	audio_play_sound(sfx_hit, 0, false);
	
	var _sin = dsin(90 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	var _cos = dcos(-90 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	
	if (obj_player.y < y){
		_cos = dcos(90 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	}
	
	obj_player.x_speed = 8 * _sin / obj_player._dist;
	
	if (obj_player.y > y){
		obj_player.y_speed = -8 * _cos / obj_player._dist;
	} else {
		obj_player.y_speed = 8 * _cos / obj_player._dist;
	}
	obj_player.knocked_back = 16;
	
	instance_create_depth(x + 8 *_sin, y + 8 *_cos, (obj_player.depth + depth) * 0.5, obj_hit_effect);

	cooldown = 16;
	
	obj_player.brightness_val = 2.0;
	
	if (hit_cooldown == 0 && abs(obj_player._dist) > 4){
		if (abs(obj_player._dist) > 8){
			audio_sound_pitch(sfx_hit_hard, obj_player._dist * 0.125);
			audio_play_sound(sfx_hit_hard, 0, false);		
		}
		
		if(obj_player.x > x){
			x_speed *= -2 * obj_player._dist * _sin
		} else {
			x_speed *= 2 * obj_player._dist * _sin
		}
		y_speed *= 2 * obj_player._dist * _cos
		hit_cooldown = 16;
		
		obj_player.camera_shake = abs(obj_player._dist);
		
		brightness_val = 2.0;
	}
}

if (place_meeting(x, y, obj_door)){
	x_speed *= -2;
	y_speed *= -2;
}

cooldown = max(0, cooldown - 1);
brightness_val += (1.0 - brightness_val) * 0.1;
