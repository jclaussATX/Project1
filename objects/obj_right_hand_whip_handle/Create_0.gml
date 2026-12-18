offset_y=0;
host=self;
rope_damp_ratio=1.5;
rope_frequency=10;
next_rope=instance_create_depth(x,y+offset_y,0,obj_rope_large);
attach=physics_joint_rope_create(host,next_rope,host.x,host.y,next_rope.x,next_rope.y,1,false);
//physics_joint_set_value(attach, phy_joint_damping_ratio,rope_damp_ratio);
//physics_joint_set_value(attach, phy_joint_frequency,rope_frequency);
with(next_rope)
	{
		parent=other.id;
	}
//function make_rope(number_repeat,the_offset,the_start,the_next_rope,the_last_rope)
//{
//	repeat(number_repeat)
//	{
//		the_offset+=1;
//		the_last_rope=the_next_rope;
//		the_next_rope=instance_create_depth(x,y+the_offset,0,the_start);
//		link=physics_joint_distance_create(the_last_rope,the_next_rope,the_last_rope.x,the_last_rope.y,the_next_rope.x,the_next_rope.y,false);	
//		physics_joint_set_value(link, phy_joint_damping_ratio,rope_damp_ratio);
//		physics_joint_set_value(link, phy_joint_frequency,rope_frequency);
//		with(the_next_rope)	
//		{
//		parent=other.the_last_rope;
//		}
//	}
//}

repeat(3)
{
	offset_y+=1;
	last_rope=next_rope;
	next_rope=instance_create_depth(x,y+offset_y,0,obj_rope_large);
	link=physics_joint_rope_create(last_rope,next_rope,last_rope.x,last_rope.y,next_rope.x,next_rope.y,1,false);
//	physics_joint_set_value(link, phy_joint_damping_ratio,rope_damp_ratio);
//	physics_joint_set_value(link, phy_joint_frequency,rope_frequency);
	with(next_rope)
	{
		parent=other.last_rope;
	}
//	make_rope(3,offset_y,obj_rope_large,next_rope,last_rope);
}

repeat(3)
{
	offset_y+=1;
	last_rope=next_rope;
	next_rope=instance_create_depth(x,y+offset_y,0,obj_rope_medium);
	link=physics_joint_rope_create(last_rope,next_rope,last_rope.x,last_rope.y,next_rope.x,next_rope.y,1,false);
//	physics_joint_set_value(link, phy_joint_damping_ratio,rope_damp_ratio);
//	physics_joint_set_value(link, phy_joint_frequency,rope_frequency);
	with(next_rope)
	{
		parent=other.last_rope;
	}
//	make_rope(3,offset_y,obj_rope_medium,next_rope,last_rope);
}

repeat(3)
{
	offset_y+=1;
	last_rope=next_rope;
	next_rope=instance_create_depth(x,y+offset_y,0,obj_rope_small);
	link=physics_joint_rope_create(last_rope,next_rope,last_rope.x,last_rope.y,next_rope.x,next_rope.y,1,false);
//	physics_joint_set_value(link, phy_joint_damping_ratio,rope_damp_ratio);
//	physics_joint_set_value(link, phy_joint_frequency,rope_frequency);
	with(next_rope)
	{
		parent=other.last_rope;
	}
//	make_rope(3,offset_y,obj_rope_small,next_rope,last_rope);
}