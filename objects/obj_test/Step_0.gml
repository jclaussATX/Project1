if(on_ground=true and on_bump=false)
{
	if((not keyboard_check(run_button)) and (not keyboard_check(crouch_button)))
	{
		if(x_move=0 and y_move=0 and action="none")
		{
		//movement="resting";
			if(alarm_get(0)=-1)
			{
				alarm[0]=rest_timer;
			}
		}
		else if(on_bump=false)
		{
			movement="walking";
			alarm[0]=-1;
		}
		else
		{
			alarm[0]=-1;
		}
	}
	else if(keyboard_check(run_button) and (not keyboard_check(crouch_button)))
	{
		movement="running";
		alarm[0]=-1;
	}
	else if((not keyboard_check(run_button)) and keyboard_check(crouch_button))
	{
		movement="crouching";
		alarm[0]=-1;
	} 
	else if(keyboard_check(run_button) and keyboard_check(crouch_button))
	{
		alarm[0]=-1;
		if(x_speed>crouch_speed)
		{
			movement="sliding";
		}
		else
		{
			movement="crouching";
		}
	}
}

switch(movement)
{
//	case "resting":
//	sprite_index=img_player_rest_front;
//	break
	
//	case "bumping":
//		img_change(img_player_bump_right,img_player_bump_left,img_player_bump_front);
//	break
	
	case "walking":
		speed_change(walk_speed,jump_walk_speed);
		img_change(img_player_walk_right,img_player_walk_left,img_player_walk_front);
	break
	
	case "running":
		speed_change(run_speed,jump_run_speed);
		img_change(img_player_run_right,img_player_run_left,img_player_run_front);
	break

	case "crouching":
		speed_change(crouch_speed,jump_crouch_speed);
		img_change(img_player_crouch_right,img_player_crouch_left,img_player_crouch_front);
	break
		
	case "sliding":
		speed_change(x_speed,jump_slide_speed);
		img_change(img_player_slide_right,img_player_slide_left,img_player_crouch_front);
		if(x_move=0)
		{
			x_speed=crouch_speed;
		}
		else
		{
			x_speed=x_speed-.3;
		}
	break
	
	case "jumping":
		img_change(img_player_jump_right,img_player_jump_left,img_player_jump_front);
	break
	
	case "landing":
		on_ground=true;
		on_bump=false;
		speed_change(crouch_speed,jump_crouch_speed);
		img_change(img_player_land_right,img_player_land_left,img_player_land_front);
		if(movement="landing")
		{
			movement="crouch";
		}
	break
}

//if(keyboard_check(whip_button))
//if(keyboard_check(action_button))

if(place_meeting(x,y+2,obj_ground))
{
	on_ground=true;
	if(y_move>0)
	{
		movement="landing"
		alarm[0]=rest_timer;
	}
	
	y_move=0;
	
	if(on_bump=false)
	{
	x_move=(keyboard_check(right_button)-keyboard_check(left_button))*x_speed;
	}
	
	if(keyboard_check(jump_button) and movement<>"landing" and movement<>"jumping")
	{
		y_move=y_speed*-1;
		movement="jumping"
		on_ground=false;
	}
}
else if(place_meeting(x,y-3,obj_ground))
{
	y_move=2;
	movement="bumping";
	sprite_index=img_player_bump_front; //moving up
	on_bump=true;
	alarm[1]=bump_timer;
}
else if(y_move<=10)
{
	y_move=y_move+1.5;
}
else if(y_move>10)
{
	y_move=10;
}

if(place_meeting(x+2,y,obj_ground))
{
	x_move=-x_move;
	movement="bumping";
	sprite_index=img_player_bump_left; //moving left hitting right wall, maybe switch sprite to right??
	on_bump=true;
	alarm[1]=bump_timer;
}
else if(place_meeting(x-2,y,obj_ground))
{
	x_move=-x_move;
	movement="bumping";
	sprite_index=img_player_bump_right; //moving right hitting left wall, maybe switch sprite to left??
	on_bump=true;
	alarm[1]=bump_timer;
}

move_and_collide(x_move,y_move,obj_ground);

//movement on ladder
//if(vspeed<>0 and on_ladder=true)
//{
//	sprite_index = spr_up;
//	image_speed=(keyboard_check(down_button)-keyboard_check(up_button))*y_spr_speed;
//}
//else
//{
//	hspeed=(keyboard_check(right_button)-keyboard_check(left_button))*x_speed;
//	if(hspeed=0 and on_ground=true)
//	{
//		sprite_index = spr_right;
//		image_speed=(keyboard_check(right_button)-keyboard_check(left_button))*x_spr_speed;
//	}
//}