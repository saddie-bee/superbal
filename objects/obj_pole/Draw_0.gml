gpu_set_blendmode_ext(bm_dest_colour, bm_inv_src_alpha);
depth = obj_player.depth - 2;
draw_sprite_ext(sprite_index, 1, x, y + sprite_height, 1, -1, 0, c_black, 0.5);
draw_sprite_ext(sprite_index, 2, x, y + sprite_height, 1, -1, 0, c_black, 0.5);
gpu_set_blendmode(bm_normal);

depth = obj_player.depth + 2;
draw_self();