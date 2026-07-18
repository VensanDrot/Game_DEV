input_function();
aimX = mouse_x;
aimY = mouse_y;

gunFire = mouse_check_button_pressed(mb_left);
gunReload = keyboard_check_pressed(ord("R"));

event_inherited();