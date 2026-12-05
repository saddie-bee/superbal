if (obj_player.y > y + 8){
	depth = obj_player.depth + 4;
} else {
	depth = obj_player.depth - 4;
}

if (activate != 1 && place_meeting(x, y, obj_player) && abs(obj_player.y - (y + 32)) < 32){
	obj_player.y_speed *= -1;
	obj_player.y += sign(obj_player.y_speed) * 2;
	
	
	audio_sound_pitch(sfx_balance, 1.5);
	audio_play_sound(sfx_balance, 0, false);
	
	instance_create_depth(x, obj_player.y - 16 - obj_player.z, (obj_player.depth + depth) * 0.5, obj_hit_effect);
}

if (activate == 0 && global.enemies_defeated >= enemy_count && distance_to_object(obj_player) < 256){
	activate = 1;
	audio_play_sound(sfx_door_open, 0, false);
}

if (activate == 1){
	door_dist = min(128, door_dist + 4);
	if (obj_player.y < (y - 64)){
		activate = 2;
		audio_play_sound(sfx_door_close, 0, false);
		global.enemies_defeated = 0;
	}
}

if (activate == 2){
	door_dist = max(0, door_dist - 8)
}

