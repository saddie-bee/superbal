//Starting coordinates
if (global.player_start_coords[1] != 0){
	x = global.player_start_coords[1];
	y = global.player_start_coords[2];
}

x_speed = 0;
y_speed = 0;

//values
accel_spd = 0.5;
decel_spd = 0.25;
turn_spd = 1;
gravity_force = 0.6;
jumping = 0;

//Input
hold_right = false;
hold_left = false;
hold_up = false;
hold_down = false;
hold_jump = false;
control_lock = false;

player_dir = 0;

//Camera
cam = view_camera[0];
	
cam_w = camera_get_view_width(cam);
cam_h = camera_get_view_height(cam);
cam_display_w = cam_w;
cam_display_h = cam_h;
	
cam_x = x;
cam_y = y;
camera_shake = 0;

cam_spd = 0.1;

cam_lock_x = 0;
cam_lock_y = 0;

//Animation
frame = 0;
grounded = true;

//Recording
record_pos = [x, y]

//Z
z = 0;
z_speed = 0;

//Health
cur_health = 100;
visual_health = 100;
player_defeated = false;
death_timer = 0;

//Collision
collision = false;
_dist = 0;
balance_lock = 0;
fall = false;
balance_speed_x = 0;
balance_speed_y = 0;
knocked_back = 0;


u_brightness = shader_get_uniform(shd_brightness, "u_brightness");
brightness_val = 0.0; 

image_speed = 0;

//audio_play_sound(boss, 1, true);
