//Declare step variables
var _x_offset=0;
var _x_min=view_x_half;
var _x_max=room_width-view_x_half;

var _y_offset=0;
var _y_min=view_y_half;
var _y_max=room_height-view_y_half; 

var _ca=global.cur_adjust; 

//Assign adjustments
if _ca!=noone
{
	_x_offset=_ca.x_offset;
	_y_offset=_ca.y_offset;
	if(_ca.camera_left_clamp)
	{
		_x_min=_ca.x+view_x_half;
	}
	
	if(_ca.camera_right_clamp)
	{
		_x_max=_ca.x+_ca.sprite_width-view_x_half;
	}
	
	if(_ca.camera_up_clamp)
	{
		_y_min=_ca.y+view_y_half;
	}
	
	if(_ca.camera_down_clamp)
	{
		_y_max=_ca.y+_ca.sprite_height-view_y_half;
	}
}

//Assign Target coordinates
x_camera_go=follow.x;
y_camera_go=follow.y;

x_camera_go=clamp(x_camera_go,_x_min,_x_max);
y_camera_go=clamp(y_camera_go,_y_min,_y_max);

//Update camera position use delta (change) 
var _dx=(x_camera_go-x);
var _dy=(y_camera_go-y);

x += _dx/10;
y += _dy/10;

//Keep camera in the room
x=clamp(x,0+view_x_half,room_width-view_x_half);
y=clamp(y,0+view_y_half,room_height-view_y_half);

//Tell the view to follow this object's position
camera_set_view_pos(cam,x-view_x_half,y-view_y_half);
