if (place_meeting(x, y, obj_player) && frame == 0 && obj_player.grounded){
	frame += 0.5;
	obj_player.z_speed = 32;
	obj_player.grounded = false;
	audio_play_sound(sfx_bounce, 0, false);
}

if (frame > 0){
	frame += 0.5
	if (frame > 7){
		frame = 0;
	}
}

depth = obj_player.depth + 2;