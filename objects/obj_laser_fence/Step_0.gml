event_inherited();

visible = true;

if (place_meeting(x, y, obj_player) || timer > 0){
	timer += 1;
}

if (timer >= 16 && cleared == false){
	activate = true;
}

if (place_meeting(x, y, obj_player) && global.enemies_defeated >= enemy_count){
	activate = false;
	cleared = true;
	global.enemies_defeated = 0;
}

if (activate){
	//Collision
	
	if (obj_player.x < bbox_left + 32){
		obj_player.x_speed = abs(obj_player.x_speed);
		
		if (abs(obj_player.x_speed) < 2){
			obj_player.x_speed = 2;
		}
		
	}
	
	if (obj_player.x > bbox_right - 32){
		obj_player.x_speed = -abs(obj_player.x_speed);
		
				
		if (abs(obj_player.x_speed) < 2){
			obj_player.x_speed = -2;
		}
	}
	
	if (obj_player.y < bbox_top + 32){
		obj_player.y_speed = abs(obj_player.y_speed);
		
		if (abs(obj_player.y_speed) < 2){
			obj_player.y_speed = 2
		}
	}
	
	if (obj_player.y > bbox_bottom - 32){
		obj_player.y_speed = -abs(obj_player.y_speed);
		
		if (abs(obj_player.y_speed) < 2){
			obj_player.y_speed = -2
		}
	}

	
}