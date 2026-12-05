var _tempframe = ((128 - (round(player_dir / 45) * 16)) mod 128) + frame;
var _tempz = max(1, z * 0.025);

var _lay_id = layer_get_id("Tiles_1");
var _map_id = layer_tilemap_get_id(_lay_id);
var _tile = tilemap_get_at_pixel(_map_id, x, y);



if (z > -2 && _tile != 0){
	draw_sprite_ext(spr_bal, _tempframe, x, y + 12, 1 / _tempz, -0.6 / _tempz, 0, c_black, 0.4);
	draw_sprite_ext(spr_bal, _tempframe, x, y + 8, 1 / _tempz, -0.6 / _tempz, 0, c_black, 0.75);
}

shader_set(shd_brightness);
shader_set_uniform_f(u_brightness, brightness_val);

if (player_defeated){
	draw_sprite_ext(spr_bal, 0, x, y, image_xscale, image_yscale, image_angle, c_white, 0);
} else {
	draw_sprite(spr_bal, _tempframe, x, y - z);
}


shader_reset();