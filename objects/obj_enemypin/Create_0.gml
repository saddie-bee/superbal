event_inherited();

state = 0;
timer = 0;
record_timer = 0;
_dir = 0;
_temp1 = 0;
_speed = 1;
in_fence = false;

image_speed = 0;

u_brightness = shader_get_uniform(shd_brightness, "u_brightness");
brightness_val = 0.0; 

pos_record = ds_list_create();

