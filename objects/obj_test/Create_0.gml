// camera pixle
if(!instance_exists(obj_player_pixel))
{
	instance_create_layer(x,y,layer,obj_player_pixel);
}

alarm[0]=-1;
alarm[1]=-1;

//variables
x_move=0;
y_move=0;
y_speed=0;
x_speed=6;
run_speed=12;
slide_speed=9;
walk_speed=6;
crouch_speed=3;
jump_walk_speed=20;
jump_crouch_speed=25
jump_run_speed=15;
jump_slide_speed=20;
y_spr_speed=1;
x_spr_speed=1;
on_ladder=false;
on_ground=true;
on_bump=false;
movement="walking";
action="none";
rest=1;
rest_timer=150;
//whipping=false;
//action=false;
bump_timer=15;

//functions
//changes sprite
function img_change(img_right,img_left,img_front)
{
	if(x_move>0)
	{
		sprite_index=img_right;
	}
	else if(x_move<0)
	{
		sprite_index=img_left;
	}
	else
	{
		sprite_index=img_front;
	}
}

//changes movement speeds
function speed_change(speed_for_x,speed_for_y)
{
	x_speed=speed_for_x;
	y_speed=speed_for_y;
}

//buttons
left_button=ord("A");
right_button=ord("D");
up_button=ord("W");
down_button=ord("S");
jump_button=vk_space;
crouch_button=ord("S");
whip_button=ord("W");
action_button=ord("Q");
run_button=vk_shift;

//sprites
img_player_rest_front=spr_test_player_rest_front;
img_player_rest_back=spr_test_player_rest_back;
img_player_rest_right=spr_test_player_rest_right;
img_player_rest_left=spr_test_player_rest_left;
img_player_walk_front=spr_test_player_walk_front;
img_player_walk_back=spr_test_player_walk_back;
img_player_walk_right=spr_test_player_walk_right;
img_player_walk_left=spr_test_player_walk_left;
img_player_run_front=spr_test_player_run_front;
img_player_run_back=spr_test_player_run_back;
img_player_run_right=spr_test_player_run_right;
img_player_run_left=spr_test_player_run_left;
img_player_crouch_front=spr_test_player_crouch_front;
img_player_crouch_back=spr_test_player_crouch_back;
img_player_crouch_right=spr_test_player_crouch_right;
img_player_crouch_left=spr_test_player_crouch_left;
img_player_slide_right=spr_test_player_slide_right;
img_player_slide_left=spr_test_player_slide_left;
img_player_bump_front=spr_test_player_bump_front;
img_player_bump_back=spr_test_player_bump_back;
img_player_bump_right=spr_test_player_bump_right;
img_player_bump_left=spr_test_player_bump_left;
img_player_jump_front=spr_test_player_jump_front;
img_player_jump_back=spr_test_player_jump_back;
img_player_jump_right=spr_test_player_jump_right;
img_player_jump_left=spr_test_player_jump_left;
img_player_land_front=spr_test_player_land_front;
img_player_land_back=spr_test_player_land_back;
img_player_land_right=spr_test_player_land_right;
img_player_land_left=spr_test_player_land_left;

//unmade sprites
img_player_slide_front=spr_test_player;
img_player_slide_back=spr_test_player;
img_player_climb_back_up=spr_test_player;
img_player_climb_back_up_whip=spr_test_player;
img_player_climb_back_up_jump=spr_test_player;
img_player_climb_back_down=spr_test_player;
img_player_climb_back_down_whip=spr_test_player;
img_player_climb_back_down_jump=spr_test_player;
img_player_climb_back_down_slide=spr_test_player;
img_player_climb_right=spr_test_player;
img_player_climb_right_whip=spr_test_player;
img_player_climb_right_jump=spr_test_player;
img_player_climb_right_down_slide=spr_test_player;
img_player_climb_left=spr_test_player;
img_player_climb_left_whip=spr_test_player;
img_player_climb_left_jump=spr_test_player;
img_player_climb_left_down_slide=spr_test_player;
img_player_action_front=spr_test_player;
img_player_action_back=spr_test_player;
img_player_action_right=spr_test_player;
img_player_action_left=spr_test_player;
