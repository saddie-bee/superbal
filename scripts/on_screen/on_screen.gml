function on_screen(){
	var _cam = view_camera[0];

	var _cam_x = camera_get_view_x(_cam);
	var _cam_y = camera_get_view_y(_cam);
	var _cam_w = camera_get_view_width(_cam);
	var _cam_h = camera_get_view_height(_cam);

	var _in_view = rectangle_in_rectangle(
	    bbox_left, bbox_top, bbox_right, bbox_bottom,
	    _cam_x, _cam_y, _cam_x + _cam_w, _cam_y + _cam_h
	);

	if (_in_view > 0) {
	    return(true);
	} else {
	   return(false);
	}
}