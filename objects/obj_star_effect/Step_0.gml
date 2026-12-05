var _xtarg = xstart + 32 * dsin(_dir);
var _ytarg = ystart + 32 * dcos(_dir);

x += (_xtarg - x) * 0.1;
y += (_ytarg - y) * 0.1;

if (round(x) = round(_xtarg) && round(y) = round(_ytarg)){
	image_alpha -= 0.1;
	if (image_alpha <= 0){
		instance_destroy();
	}
}