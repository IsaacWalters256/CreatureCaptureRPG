extends Node2D

var cniu = []
var mode = "none"#level select
var current_creature_selected = 0

func _ready():
	roster_updated([])

func roster_updated(creatures):
	for ch in get_node("CRC").get_children():
		ch.visible = false
		ch.linked_creature = null
	
	while creatures.size() > 3:
		var found_dead = false
		for c in creatures:
			if c.dead == true:
				found_dead = true
				creatures.remove_at(creatures.find(c))
		if !found_dead:
			creatures.pop_back()
	
	cniu = []
	for cr in creatures.size():
		if cr < 3:
			var chi = get_node("CRC").get_children()
			chi[cr].visible = true
			chi[cr].linked_creature = creatures[cr]
			chi[cr].update_labels()
			cniu.append(chi[cr])

func turn_ui(turn_on):
	if turn_on == true:
		if cniu.size() > 0:
			mode = "none"
			get_node("PUILevelPointer").visible = true
			current_creature_selected = 0
			get_node("PUILevelPointer").position.y = cniu[current_creature_selected].position.y + 20
			update_pointer_text()
		else:
			get_parent().mode = "none"
	else:
		mode = "none"
		get_parent().mode = "none"
		get_node("PUILevelPointer").visible = false

func update_pointer_text():
	#cniu[current_creature_selected].linked_creature
	if cniu[current_creature_selected].linked_creature.level[0] > cniu[current_creature_selected].linked_creature.levels_chosen_upto:
		get_node("PUILevelPointer/LevelUp").visible = true
	else:
		get_node("PUILevelPointer/LevelUp").visible = false
	if current_creature_selected != 0:
		get_node("PUILevelPointer/MoveForward").visible = true
	else:
		get_node("PUILevelPointer/MoveForward").visible = false
	if current_creature_selected != cniu.size()-1:
		get_node("PUILevelPointer/MoveBack").visible = true
	else:
		get_node("PUILevelPointer/MoveBack").visible = false

func load_leveling_ui(creature_ref):
	pass

#if chosen_option == "hp_boost":
#		hp[1] = hp[1] + 7
#	elif chosen_option == "attack_boost":
#		attack[1] = attack[1] + 1
#	elif chosen_option == "defence_boost":
#		defence[1] = defence[1] + 1
#	else:
#		known_moves.append(chosen_option)

func ui_button_pressed(button_type):
	if button_type == "Select":
		turn_ui(false)
	elif mode == "none":
		if button_type == "Down":
			if current_creature_selected != cniu.size()-1:
				current_creature_selected = current_creature_selected + 1
				update_pointer_text()
				get_node("PUILevelPointer").position.y = cniu[current_creature_selected].position.y + 20
		elif button_type == "Up":
			if current_creature_selected != 0:
				current_creature_selected = current_creature_selected - 1
				update_pointer_text()
				get_node("PUILevelPointer").position.y = cniu[current_creature_selected].position.y + 20
		elif button_type == "A":
			if current_creature_selected != 0:
				get_parent().linked_player.creatures.remove_at(current_creature_selected)
				get_parent().linked_player.creatures.push_front(cniu[current_creature_selected].linked_creature)
				turn_ui(false)
				get_parent().update_roster()
		elif button_type == "B":
			if current_creature_selected != cniu.size()-1:
				get_parent().linked_player.creatures.remove_at(current_creature_selected)
				get_parent().linked_player.creatures.push_back(cniu[current_creature_selected].linked_creature)
				turn_ui(false)
				get_parent().update_roster()
#		elif button_type == "X":
#			if cniu[current_creature_selected].linked_creature.level[0] > cniu[current_creature_selected].linked_creature.levels_chosen_upto:
#				mode = "leveling"
				
