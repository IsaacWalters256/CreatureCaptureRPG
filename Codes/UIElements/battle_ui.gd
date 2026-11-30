extends Node2D


@onready var bui_refs = [get_node("BUIOptions/BUIOptionSect1"),get_node("BUIOptions/BUIOptionSect2"),get_node("BUIOptions/BUIOptionSect3"),get_node("BUIOptions/BUIOptionSect4"),get_node("BUIOptions/BUIOptionSect5")]
var bui_options = []
@onready var md = get_node("MoveDictionary")
var temp_battle_storage = [null,0]
var ui_active = false




func reset_bui():
	bui_options = [[
	["Creature Attack",true,["creature",null,"c_move","target_type"],"Use a creature move."],#this,front c moves, target
	["Scout",false,["creature",null,"scout"],"Look at a creatures level or hp."],#this,creatures on field (a does nothing)
	["Use Item",false,["creature",null,"item"],"Use a helpful item."],#this, item type, item
	["Class Ability",false,["creature",null,"a_move"],"Use one of your class abilities that you definitely have."],#idk
	["Capture",false,["creature",null,"capture"],"Try to capture the front creature."],#this
	["Retreat",false,["creature",null,"retreat"],"Lose this battle."],#this
]]

func render_bui():
	for bref in bui_refs:
		bref.visible = false
		for brefc in bref.get_children():
			brefc.text = ""
	for bo in bui_options.size():
		bui_refs[bo].visible = true
		for boo in bui_options[bo].size():
			bui_refs[bo].get_node("Option" + str(boo+1)).text = bui_options[bo][boo][0]
			#bui_refs[bo].get_node("Option" + str(boo+1)).visible = true
			if bui_options[bo][boo][1] == true:
				bui_refs[bo].get_node("Option" + str(boo+1)).modulate = Color(1,1,0)
			else:
				bui_refs[bo].get_node("Option" + str(boo+1)).modulate = Color(1,1,1)
	update_selection_arrow(0)
			#temp_battle_storage#battle ref, current team, [0].team_holder[temp_battle_storage[1]]
	#bui_options
	#bui_refs

func update_creature_ref_options(what_the_refs_are):
	for cg in bui_options[bui_options.size()-1].size():
		#bui_options[bui_options.size()-1][cg][2][3] = what_the_refs_are[cg]
		if what_the_refs_are[cg] == "self":#t_e_any, #t_any, e_first
			bui_options[bui_options.size()-1][cg][2][1] = temp_battle_storage[0].team_holder[temp_battle_storage[1]][2][0]
		elif what_the_refs_are[cg] == "e_first" || what_the_refs_are[cg] == "t_any" || what_the_refs_are[cg] == "t_e_any":
			var enemy_team = 0
			if temp_battle_storage[1] == 0:
				enemy_team = 1
			bui_options[bui_options.size()-1][cg][2][1] = temp_battle_storage[0].team_holder[enemy_team][2][0]

func previous_bui():
	if bui_options.size() > 1:
		for br in bui_refs[bui_options.size()-1].get_children():
			br.text = ""
			br.modulate = Color(1,1,1)
		bui_refs[bui_options.size()-1].visible = false
		bui_options.pop_back()

func select_current_bui():
	var current_bui = ["Scout",false,["creature",null,"scoutz","target"],"scout out options"]
	for cb in bui_options[bui_options.size()-1]:
		if cb[1] == true:
			current_bui = cb
	#if current_bui[2][2] == "move" || itme???
	if current_bui[2][2] == "capture":
		temp_battle_storage[0].battle_action(["capture"])
	elif current_bui[2][2] == "retreat":
		temp_battle_storage[0].battle_action(["retreat"])
	elif current_bui[2][2] == "scoutz":
		pass
	elif md.md.has(current_bui[2][2]):
		temp_battle_storage[0].battle_action([current_bui[2][2],current_bui[2][1]])
	elif current_bui[2][2] == "c_move" || current_bui[2][2] == "a_move" || current_bui[2][2] == "scout" || current_bui[2][2] == "items":
		populate_next_options_bui(current_bui)
	

func populate_next_options_bui(pop_info): #adds the next array to bui_options
	#["Creature Attack",true,["creature",null,"c_move"],"use a creature move"]
	var new_bui_info = []
	var creature_ref_array = ["none","none","none","none","none","none"]
	if pop_info[2][2] == "scout":
		#for creature in temp_battle_storage[0].team_holder[0][2]:
		if temp_battle_storage[0].team_holder[0][2].size() > 2:
			var creature = temp_battle_storage[0].team_holder[0][2][2]
			new_bui_info.append([creature.creature_type,false,["creature",creature,"scoutz"],creature.description])
		if temp_battle_storage[0].team_holder[0][2].size() > 1:
			var creature = temp_battle_storage[0].team_holder[0][2][1]
			new_bui_info.append([creature.creature_type,false,["creature",creature,"scoutz"],creature.description])
		if temp_battle_storage[0].team_holder[0][2].size() > 0:
			var creature = temp_battle_storage[0].team_holder[0][2][0]
			new_bui_info.append([creature.creature_type,false,["creature",creature,"scoutz"],creature.description])
		for creature in temp_battle_storage[0].team_holder[1][2]:
			new_bui_info.append([creature.creature_type,false,["creature",creature,"scoutz"],creature.description])
		creature_ref_array = ["none","none","none","none","none","none"]
	elif pop_info[2][2] == "c_move":
		creature_ref_array = ["none","none","none","none","none","none"]
		#,"e_first", self, none, a_first (thats just self), 
		for m in pop_info[2][1].known_moves.size():
			creature_ref_array[m] = md.md[pop_info[2][1].known_moves[m]][2]
			new_bui_info.append([md.md[pop_info[2][1].known_moves[m]][1],false,["creature",null,md.md[pop_info[2][1].known_moves[m]][0],md.md[pop_info[2][1].known_moves[m]][2]],md.md[pop_info[2][1].known_moves[m]][3]])
		new_bui_info[0][1] = true
	elif pop_info[2][2] == "c_move":#t_e_any, #t_any
		pass#selected_creature
	else:#a_move items
		creature_ref_array = ["self","self","self","self","self","self"]
	
	if new_bui_info != []:
		new_bui_info[0][1] = true
		bui_options.append(new_bui_info)
		update_creature_ref_options(creature_ref_array)
		render_bui()

func update_selection_arrow(c_selected):
	#var current_selected = 0
	if bui_options[bui_options.size()-1][c_selected][2][0] == "creature":#creature/move/npc ref?
		get_node("PointerSprite").position.x = (bui_options[bui_options.size()-1][c_selected][2][1].get_global_position().x - get_parent().linked_camera.position.x)* get_parent().linked_camera.get_parent().get_parent().cam_zoom + get_parent().linked_camera.get_parent().size.x/2
		var temp_text_string = ""
		temp_text_string = temp_text_string + bui_options[bui_options.size()-1][c_selected][2][1].creature_type + " - " + bui_options[bui_options.size()-1][c_selected][2][1].unique_name + ": lvl " + str(bui_options[bui_options.size()-1][c_selected][2][1].level[0])
		get_node("TopLeftText").text = temp_text_string
		get_node("TopLeftText").visible = true
		temp_text_string = bui_options[bui_options.size()-1][c_selected][2][1].current_emotion + " " + str(bui_options[bui_options.size()-1][c_selected][2][1].hp[0]) + "hp/" + str(bui_options[bui_options.size()-1][c_selected][2][1].hp[1]) + "hp"
		get_node("TopRightText").text = temp_text_string
		get_node("TopRightText").visible = true
		#bui_options[bui_options.size()-1][c_selected][2][1]
		#temp_battle_storage#battle ref, current team, [0].team_holder[temp_battle_storage[1]]


func ui_button_pressed(button_type):
	if ui_active == true:
		if button_type == "B":
			previous_bui()
		elif button_type == "A" || button_type == "LT":
			select_current_bui()
		elif button_type == "Up":
			var current_selected = 0
			for boo in bui_options[bui_options.size()-1].size():
				if bui_options[bui_options.size()-1][boo][1] == true:
					current_selected = boo
					bui_options[bui_options.size()-1][boo][1] = false
					bui_refs[bui_options.size()-1].get_node("Option" + str(boo+1)).modulate = Color(1,1,1)
			if current_selected != 0:
				current_selected = current_selected - 1
			bui_options[bui_options.size()-1][current_selected][1] = true
			bui_refs[bui_options.size()-1].get_node("Option" + str(current_selected+1)).modulate = Color(1,1,0)
			get_node("BodyLabel").text = bui_options[bui_options.size()-1][current_selected][3]
			update_selection_arrow(current_selected)
		elif button_type == "Down":
			var current_selected = 0
			for boo in bui_options[bui_options.size()-1].size():
				if bui_options[bui_options.size()-1][boo][1] == true:
					current_selected = boo
					bui_options[bui_options.size()-1][boo][1] = false
					bui_refs[bui_options.size()-1].get_node("Option" + str(boo+1)).modulate = Color(1,1,1)
			if current_selected != bui_options[bui_options.size()-1].size()-1:
				current_selected = current_selected + 1
			bui_options[bui_options.size()-1][current_selected][1] = true
			bui_refs[bui_options.size()-1].get_node("Option" + str(current_selected+1)).modulate = Color(1,1,0)
			get_node("BodyLabel").text = bui_options[bui_options.size()-1][current_selected][3]
			update_selection_arrow(current_selected)
