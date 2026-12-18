//Assign Variables

//screen
//window_set_size(1280,1024);

// Camera Administration

cam=view_camera[0];
follow=obj_test;
view_x_half=camera_get_view_width(cam)/2;
view_y_half=camera_get_view_height(cam)/2;

//global variables
global.cur_adjust=noone;

//coordinates
x_camera_go=0;
y_camera_go=0;
camera_up_clamp=false;
camera_down_clamp=false;
camera_right_clamp=false;
camera_left_clamp=false;