if (obj_player.y > y + 8){
	depth = obj_player.depth + 4;
} else {
	depth = obj_player.depth - 4;
}

if (activate != 1 && place_meeting(x, y, obj_player) && abs(obj_player.y - (y + 32)) < 32){
	obj_player.y_speed *= -1;
	obj_player.y += sign(obj_player.y_speed) * 2;
}

if (activate == 0 && global.enemies_defeated >= enemy_count && distance_to_object(obj_player) < 256){
	activate = 1;
}

if (activate == 1){
	door_dist = min(128, door_dist + 4);
	if (obj_player.y < (y - 64)){
		activate = 2;
		global.enemies_defeated = 0;
	}
}

if (activate == 2){
	door_dist = max(0, door_dist - 8)
}

