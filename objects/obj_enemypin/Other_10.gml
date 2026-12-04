/// @desc Wander
timer += 1;
 _speed = 0;
 
if ((timer mod 128) == 0) _temp1 = round(random_range(112, 128));

//Collision
var _lay_id = layer_get_id("Tiles_1");
var _map_id = layer_tilemap_get_id(_lay_id);
var _tile = tilemap_get_at_pixel(_map_id, x + 64 * dsin(_dir + 90), y + 64 * dcos(_dir + 90));

if (timer > 64 && abs(x - xstart) > 64) || timer > 64 && (abs(y - ystart) > 64) || (_tile == 0){
	timer = 0;
	_dir += 180;
}

if (place_meeting(x, y, obj_laser_fence)){
	in_fence = true;
	var _fence = instance_place(x, y, obj_laser_fence);
	
	if (timer > 32 && (abs(x - _fence.x) > _fence.sprite_width * 0.5 - 64 || abs(y - _fence.y) > _fence.sprite_height * 0.5 - 64)){
		timer = 0;
		_dir += 180;
	}
}

if (timer mod 128 >= _temp1){
	if ((timer mod 128) == _temp1){
		_temp1 = round(random_range(0, 1));
		
		if  _temp1 == 0{
			_temp1 = -1;
		}
	}
	
	_dir += _temp1 * 10;
} 

if (distance_to_object(obj_player) < 64){
	state = 1;
}