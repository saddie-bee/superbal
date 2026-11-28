event_user(state);

x_speed += (_speed * dsin(_dir + 90) - x_speed) * 0.05;
y_speed += (_speed * dcos(_dir + 90) - y_speed) * 0.05;

x += x_speed
y += y_speed
z += z_speed

hit_cooldown = max(0, hit_cooldown - 1);

var _player_pointing_dir = (point_direction(x, y, obj_player.x, obj_player.y));

if (_player_pointing_dir < 45 || _player_pointing_dir > 225){
	depth = 102;
} else {
	depth = 98;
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
	}
}