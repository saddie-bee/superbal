var _player_pointing_dir = (point_direction(x, y, obj_player.x, obj_player.y));

if (obj_player.y > y){
	depth = obj_player.depth + 2;
} else {
	depth = obj_player.depth - 2;
}

if ((obj_player.z < 4 && _player_pointing_dir < 45 || _player_pointing_dir > 225) && cooldown == 0 && place_meeting(x, y, obj_player)){
	
	var _sin = dsin(90 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	var _cos = dcos(45 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	
	if (obj_player.y > y){
		_cos = dcos(-45 + point_direction(x, y, obj_player.x - obj_player.x_speed, obj_player.y - obj_player.y_speed));
	}
	
	audio_sound_pitch(sfx_balance, 1.5);
	audio_play_sound(sfx_balance, 0, false);
	
	obj_player.x_speed = 2 * _sin 
	
	if (obj_player.y > y){
		obj_player.y_speed = -2 * _cos
	} else {
		obj_player.y_speed = 2 * _cos 
	}
	
	instance_create_depth(obj_player.x + 8 *_cos, obj_player.y + 8 *_sin, (obj_player.depth + depth) * 0.5, obj_hit_effect);

	cooldown = 16;
}

cooldown = max(0, cooldown - 1);
