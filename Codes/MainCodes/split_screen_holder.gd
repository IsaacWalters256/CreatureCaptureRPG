extends Node2D

var split_cons = []
var puis = []

func _ready():
	pass_player_info([["press_unpress"]])#,"controller0"


func pass_player_info(info):
	for p in info[0].size():
		var split_con_inst = load("res://Codes/MainCodes/split_con_1.tscn").instantiate()
		split_con_inst.a_character = p
		self.add_child(split_con_inst)
		split_cons.append(split_con_inst)
		var p_ui_inst = load("res://Codes/MainCodes/player_ui.tscn").instantiate()
		p_ui_inst.linked_camera = split_con_inst.cam_ref
		p_ui_inst.player_number = p
		self.add_child(p_ui_inst)
		puis.append(p_ui_inst)
		if p == 0:
			var game_inst = load("res://Codes/MainCodes/current_game.tscn").instantiate()
			split_con_inst.get_node("SubViewport").add_child(game_inst)
		else:
			split_con_inst.get_node("SubViewport").world_2d = split_cons[0].get_node("SubViewport").find_world_2d()
	
	split_cons[0].get_node("SubViewport/CurrentGame").pass_player_info(info, self,puis)
	
	for c in split_cons.size():
		split_cons[c].pc_ref = split_cons[0].get_node("SubViewport/CurrentGame").player_characters[c]
	
	#1152, 648
	var split_pos_x = [0]
	var split_pos_y = [0]
	var split_size_x = [1152]
	var split_size_y = [648]
	var cam_offset_x = [0]
	var cam_offset_y = [0]
	
	if split_cons.size() == 2:
		split_pos_x = [0,0]
		split_pos_y = [0,324]
		split_size_x = [1152,1152]
		split_size_y = [324,324]
		cam_offset_x = [0,0]
		cam_offset_y = [162,162]
	
	for sc in split_cons.size():
		split_cons[sc].position.x = split_pos_x[sc]
		split_cons[sc].position.y = split_pos_y[sc]
		split_cons[sc].size.x = split_size_x[sc]
		split_cons[sc].size.y = split_size_y[sc]
		split_cons[sc].get_node("SubViewport").size.x = split_size_x[sc]
		split_cons[sc].get_node("SubViewport").size.y = split_size_y[sc]
		split_cons[sc].cam_offset[0] = cam_offset_x[sc]
		split_cons[sc].cam_offset[1] = cam_offset_y[sc]
		puis[sc].render_ui([split_pos_x[sc],split_pos_y[sc]],[split_size_x[sc],split_size_y[sc]])
	
	
	
	
#	elif split_cons.size() == 3:
#		split_cons[0].get_node("SubViewport").size.x = 828
#		split_cons[0].get_node("SubViewport").size.y = 324
#		#split_cons[0].position.y = 324
#		split_cons[1].get_node("SubViewport").size.x = 828
#		split_cons[1].get_node("SubViewport").size.y = 324
#		split_cons[1].position.y = 324
#		split_cons[2].get_node("SubViewport").size.x = 324
#		split_cons[2].get_node("SubViewport").size.y = 648
#		split_cons[2].position.x = 828
