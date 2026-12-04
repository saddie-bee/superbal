image_index = 0;
draw_self();


for (i = -90; i < abs(sprite_width) * 0.5 - 16; i += 8){
	gpu_set_blendmode(bm_max);
		
	draw_sprite(spr_sparkle_effect, floor(random_range(0, 4)), x + image_xscale * i, y + (i * 0.5));
		
	gpu_set_blendmode(bm_normal);
}

image_index = 1;
draw_self();


