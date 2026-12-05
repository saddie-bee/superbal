gpu_set_blendmode(bm_max);

for (var i = 0; i < 360; i += 6){
	draw_sprite_ext(spr_sparkle_effect, random_range(0, 4), x + dsin(i) * 64, y + dcos(i) * 32, 1, 1, 0, c_white, 1);
}

gpu_set_blendmode(bm_normal);
