if(vspeed=0 and hspeed=0){
	sprite_index = spr_climber_rest;
}

vspeed=(keyboard_check(down_button)-keyboard_check(up_button))*y_speed;
if(vspeed<>0){
	sprite_index = spr_climber_up_down;
	image_speed=(keyboard_check(down_button)-keyboard_check(up_button))*y_spr_speed;
}
else{
	hspeed=(keyboard_check(right_button)-keyboard_check(left_button))*x_speed;
	if(hspeed<>0){
		sprite_index = spr_climber_left_right;
		image_speed=(keyboard_check(right_button)-keyboard_check(left_button))*x_spr_speed;
	}
}