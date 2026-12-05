hold_right = keyboard_check(vk_right);
hold_left = keyboard_check(vk_left);
hold_up = keyboard_check(vk_up);
hold_down = keyboard_check(vk_down);
hold_jump = keyboard_check(ord("Z"))
press_jump = keyboard_check_pressed(ord("Z"))

record_pos[1] = x;
record_pos[2] = y;

knocked_back = max(0, knocked_back - 1);

brightness_val += (1.0 - brightness_val) * 0.1;
