//sprite_index=img_player_rest_front;
movement="resting";
rest=random(4);

if(rest>3)
{
	sprite_index=img_player_rest_back;
}
else if(rest>2)
{
	sprite_index=img_player_rest_front;
}
else if(rest>1)
{
	sprite_index=img_player_rest_right;
}
else
{
	sprite_index=img_player_rest_left;
}
alarm[0]=-1