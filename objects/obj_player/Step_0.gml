if (player_defeated){
	death_timer += 1;
	if (death_timer > 31){
		room_restart();
	}
	exit;
}

if (grounded){
	player_state_movement();
} else {
	player_state_airborne();
}


//Collision
var _lay_id = layer_get_id("Tiles_1");
var _map_id = layer_tilemap_get_id(_lay_id);
var _tile = tilemap_get_at_pixel(_map_id, x + x_speed, y + y_speed);

if (grounded && knocked_back == 0 && _tile == 0 && !fall){
	audio_play_sound(sfx_balance, 0, false);
	brightness_val = 2.0;
	balance_lock = 24;
	fall = true;
	x -= x_speed;
	y -= y_speed;
	balance_speed_x = x_speed;
	balance_speed_y = y_speed
	camera_shake = 8;
	
	repeat(4){
		var _star = instance_create_depth(x + x_speed, y + 16 + y_speed, depth - 2, obj_star_effect);
		_star._dir = random_range(0, 360);
	}
} 

if (knocked_back > 0){
	balance_lock = 0;
	fall = true;
}


if (sign(balance_speed_y) != sign(y_speed) || sign(balance_speed_x) != sign(x_speed)){
	fall = false;
}

if (balance_lock = 1){
	x += x_speed;
	y += y_speed;
}

balance_lock = max(0, balance_lock - 1);

_tile = tilemap_get_at_pixel(_map_id, x, y);

if (_tile == 0 && z < 0){
	depth = 444;
} else {
	if (z < 0 && z > -8){
		grounded = 1
		z_speed = 0;
	
		if floor (z_speed) == 0{
			z_speed = 0;
		}
	
		if z_speed != 0{
			audio_play_sound(Chair_Bounce, 1, false);
		}
		depth = 100;
	}
}

if(grounded){
	depth = 100;
}

z_speed -= gravity_force;

if (balance_lock == 0){
	x += x_speed;
	y += y_speed;
}
z += z_speed;


if (_tile != 0 && z_speed < 0 && z >= 0 && z <= abs(z_speed)){
	z_speed = 0;
	
	if floor (z_speed) == 0{
		z_speed = 0;
	}
	
	if z_speed != 0{
		audio_play_sound(Chair_Bounce, 1, false);
	}
}

if (_tile != 0 && z < 0 && z >= -8){
	grounded = 1
	z_speed = 0;
	
	if floor (z_speed) == 0{
		z_speed = 0;
	}
	
	if z_speed != 0{
		audio_play_sound(Chair_Bounce, 1, false);
	}
	
	z = z_speed;
	jumping = 0;
}


//Respawning
if (z <= -256 && !player_defeated){
	player_defeated = true;
	camera_shake = 20;
	audio_play_sound(sfx_death, 0, false);
	instance_create_depth(x, y - z, depth - 2, obj_hit_effect)
	obj_ripple_transition.x = -3024;
}
