frame = 0;

repeat(4){
	var _star = instance_create_depth(x, y, depth - 2, obj_star_effect);
	_star._dir = random_range(0, 360);
}