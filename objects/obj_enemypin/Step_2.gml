if (!on_screen){
	exit;
}

event_user(state);

x_speed += (_speed * dsin(_dir + 90) - x_speed) * 0.05;
y_speed += (_speed * dcos(_dir + 90) - y_speed) * 0.05;

x += x_speed
y += y_speed
z += z_speed

hit_cooldown = max(0, hit_cooldown - 1);

if (record_timer mod 4 == 0){
	ds_list_add(pos_record, x, y, _dir, z)
	
	if (ds_list_size(pos_record) > 32){
		ds_list_delete(pos_record, 1);
		ds_list_delete(pos_record, 1);
		ds_list_delete(pos_record, 1);
		ds_list_delete(pos_record, 1);
	}
}

var _player_pointing_dir = (point_direction(x, y, obj_player.x, obj_player.y));

if (_player_pointing_dir < 45 || _player_pointing_dir > 225){
	depth = obj_player.depth + 2;
} else {
	depth = obj_player.depth - 2;
}
var _pin = ""

if (instance_number(obj_enemypin) > 1){
	_pin = instance_nearest(x, y, obj_enemypin);
	
	if (abs(x-_pin.x) <= 19 && abs(y-_pin.y) <= 41){
		var _pin_pointing_dir = (point_direction(x, y, _pin.x, _pin.y));
	
		if (_pin_pointing_dir < 45 || _pin_pointing_dir > 225){
			depth = _pin.depth + 1;
		} else {
			depth = _pin.depth - 1;
		}
	}
}

//Collision
var _lay_id = layer_get_id("Tiles_1");
var _map_id = layer_tilemap_get_id(_lay_id);
var _tile = tilemap_get_at_pixel(_map_id, x, y);

if (_tile == 0 || z < -2){
	z_speed -= 0.25
	depth = 444;
	
	if (z < -128){
		instance_create_depth(x, y - z, depth, obj_hit_effect);
		instance_destroy();
		audio_play_sound(sfx_enemy_defeated, 0, false);
	}
}

var _fence = instance_nearest(x, y, obj_laser_fence);

if (in_fence && _fence.activate && (abs(x - _fence.x) > _fence.sprite_width * 0.5 - 16 || abs(y - _fence.y) > _fence.sprite_height * 0.5 - 16)){
	instance_create_depth(x, y - z, depth - 4, obj_hit_effect);
	instance_destroy();
	audio_sound_pitch(sfx_electricity, random_range(0.9, 1.2));
	audio_play_sound(sfx_electricity, 0, false);
}


//Colliding with another pin
if (instance_number(obj_enemypin) > 1){
	
	_pin = instance_place(x, y, obj_enemypin);
	
	if (_pin != -4 && _pin.object_index == obj_enemypin){
		var _sin = dsin(90 + point_direction(x, y, _pin.x - _pin.x_speed, _pin.y - _pin.y_speed));
		var _cos = dcos(-90 + point_direction(x, y, _pin.x - _pin.x_speed, _pin.y - _pin.y_speed));
		if (_pin.y < y){
			_cos = dcos(90 + point_direction(x, y, _pin.x - _pin.x_speed, _pin.y - _pin.y_speed));
		}

		if (cooldown == 0 && place_meeting(x, y, _pin)){
			x_speed = -4 * _sin;
			y_speed = -4 * _cos
			_pin.x_speed = 4 * _sin;
			_pin.y_speed = 4 * _cos
			cooldown = 16;
			_pin.cooldown = 16;
		}
	}
}

record_timer += 1;