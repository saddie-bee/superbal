if (place_meeting(x, y, obj_player)){
	global.player_start_coords[1] = x;
	global.player_start_coords[2] = y;
	active = true;
}

timer += 1;

show_debug_message(global.player_start_coords[1]);