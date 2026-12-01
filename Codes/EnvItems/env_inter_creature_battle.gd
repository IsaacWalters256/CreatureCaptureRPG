extends Node2D

var what_is = "interactable" #16
var is_active = true
#@export var tiles_wide = 1

var top_label = "Battle Creatures"
var bot_label = ""

var inter_type = "creature_battle"
@export var battle_type = "nonhostile" #nonhostile, hostile, pvp, npc
@export var creatures = [["K",0],["K",0],["K",0]]
@export var attacko_creatures = [["K",0],["K",0],["K",0]]
@export var anpc = "K"
var creature_refs = []
var npc_ref = null
var dead_creature_refs = []
@onready var md = get_node("MoveDictionary")
@export var randos_battle = false
@export var victory_xp = 1#TODO: add this!!!

var rng = RandomNumberGenerator.new()

var battle_cams = []

var battle_points = [[],[]]
var creature_labels = []

var team_holder = [
	[["empty",null,0],false,[]],#[player controlled,ref,team_number],is_there_turn,[creature_roster]
	[["empty",null,1],false,[]]
]


var future_commands = []

# Called when the node enters the scene tree for the first time.
func _ready():
	battle_points[0].append(get_node("BattlePoints/BattlePoint1"))
	battle_points[0].append(get_node("BattlePoints/BattlePoint2"))
	battle_points[0].append(get_node("BattlePoints/BattlePoint3"))
	battle_points[0].append(get_node("BattlePoints/BattlePoint4"))
	battle_points[0].append(get_node("BattlePoints/BattlePoint5"))
	battle_points[1].append(get_node("BattlePoints/BattlePoint6"))
	battle_points[1].append(get_node("BattlePoints/BattlePoint7"))
	battle_points[1].append(get_node("BattlePoints/BattlePoint8"))
	battle_points[1].append(get_node("BattlePoints/BattlePoint9"))
	battle_points[1].append(get_node("BattlePoints/BattlePoint10"))
	
	var temp_level = 0
	for c in creatures:
		if c[0] != "K":
			var creature_inst = load("res://Codes/Creatures/creature.tscn").instantiate()
			creature_inst.init_creature(c[0],c[1],get_parent().get_parent().get_parent())
			creature_refs.append(creature_inst)
			temp_level = temp_level + c[1]
	bot_label = "Level: " + str(temp_level)
	
	if anpc != "K":
		npc_ref = get_node(anpc)
	
	for c in creature_refs:
		c.position.x = 25 + creature_refs.find(c) * 25
		self.add_child(c)
		#["creature_ani",wait_for_this,creature_ref,"_walk"]
		c.play_ani("_idle", false)
		c.creature_pos = [c.position.x,c.position.y]
	pass #get_node("Area2D/CollisionShape2D").shape.size.x = tiles_wide * 16
	if randos_battle:
		inter_rando_battle()

func inter_acta(player_ref, player_number):
	if is_active == true:
		if player_ref.creatures.size() > 0:
			is_active = false
			team_holder[0][0][0] = "pc"
			team_holder[0][0][1] = player_ref
			team_holder[0][2] = player_ref.creatures
			if npc_ref != null:
				team_holder[1][0][0] = "npc"
				team_holder[1][0][1] = npc_ref
				team_holder[1][2] = npc_ref.creatures
				start_battle()
			elif creature_refs.size() > 0:
				team_holder[1][0][0] = "wild"
				team_holder[1][0][1] = null
				team_holder[1][2] = creature_refs
				start_battle()
			for creature in team_holder[0][2]:
				creature.on_team_zero = true
			for creature in team_holder[1][2]:
				creature.on_team_zero = false

func inter_rando_battle():
	var attacko_creature_refs = []
	for c in attacko_creatures:
		if c[0] != "K":
			var creature_inst = load("res://Codes/Creatures/creature.tscn").instantiate()
			creature_inst.init_creature(c[0],c[1],get_parent().get_parent().get_parent())
			self.add_child(creature_inst)
			attacko_creature_refs.append(creature_inst)
			creature_inst.position.x = -25
			creature_inst.play_ani("_idle", false, -1, true)
			creature_inst.creature_pos = [creature_inst.position.x,creature_inst.position.y]
	
	if anpc != "K":
		npc_ref = get_node(anpc)
	else:
		team_holder[0][0][0] = "wild"
		team_holder[1][0][0] = "wild"
		team_holder[0][0][1] = null
		team_holder[1][0][1] = null
		team_holder[1][2] = creature_refs
		team_holder[0][2] = attacko_creature_refs
	
	for creature in team_holder[0][2]:
		creature.on_team_zero = true
	for creature in team_holder[1][2]:
		creature.on_team_zero = false
	
	start_battle()

func start_battle():
	is_active = false
	
	var first_team = team_holder.pick_random()
	first_team[1] = true
	#team_holder[1][1] = true
	
	if team_holder[0][0][0] == "pc":
		team_holder[0][0][1].start_battle(self,true)
		battle_cams.append(team_holder[0][0][1].get_parent().get_parent().get_parent().get_parent().get_parent().get_parent().split_cons[team_holder[0][0][1].get_parent().player_number])
	if team_holder[1][0][0] == "pc":
		team_holder[1][0][1].start_battle(self,false)
		battle_cams.append(team_holder[1][0][1].get_parent().get_parent().get_parent().get_parent().get_parent().get_parent().split_cons[team_holder[1][0][1].get_parent().player_number])
	
	for bc in battle_cams:
		bc.mode = "battle"
		bc.cam_target_pos = [get_global_position().x,get_global_position().y]
		bc.cam_zoom = 1.5
	
	for t in team_holder:
		if t[0][0] == "pc" || t[0][0] == "npc":
			for creature in t[2].size():
				t[2][creature].visible = false
				t[2][creature].disable_phy(false)
				t[2][creature].reset_stats()
				if t[0][2] == 0:
					t[2][creature].passive_facing = true
				else:
					t[2][creature].passive_facing = false
				self.add_child(t[2][creature])
				future_commands.append(["creature_tp",true,t[2][creature],[battle_points[t[0][2]][creature].position.x,battle_points[t[0][2]][creature].position.y]])
				future_commands.append(["creature_visible",false,t[2][creature],true])
				future_commands.append(["creature_ani",true,t[2][creature],"_enter"])
				future_commands.append(["creature_ani",false,t[2][creature],"_idle"])
		elif t[0][0] == "wild":
			for creature in t[2].size():
				t[2][creature].disable_phy(false)
				t[2][creature].reset_stats()
				if t[0][2] == 0:
					t[2][creature].passive_facing = true
				else:
					t[2][creature].passive_facing = false
				future_commands.append(["creature_ani",false,t[2][creature],"_walk"])
				future_commands.append(["creature_move",true,t[2][creature],[battle_points[t[0][2]][creature].position.x,battle_points[t[0][2]][creature].position.y]])
				future_commands.append(["creature_ani",false,t[2][creature],"_idle"])
	
	spawn_creature_labels()
	next_command()

func battle_action(action_info):
	if team_holder[0][0][0] == "pc":
		team_holder[0][0][1].linked_ui.enable_battle_ui(false,self,0)
	if team_holder[1][0][0] == "pc":
		team_holder[1][0][1].linked_ui.enable_battle_ui(false,self,0)
	if action_info[0] == "capture":
		if team_holder[0][1] == false && team_holder[0][0][0] == "wild":
			capture_creature(0)
		elif team_holder[1][1] == false && team_holder[1][0][0] == "wild":
			capture_creature(1)
		next_command()
	#["retreat"]
	elif action_info[0] == "retreat":
		if team_holder[0][1] == false:
			end_battle(0)
		else:
			end_battle(1)
	elif md.md.has(action_info[0]):
		#action_info[1]#creature using the move
		add_ability_commands(action_info)
		next_command()

func add_ability_commands(action_info):
	var temp_commands = md.md[action_info[0]][4].duplicate(true)
	print(md.md[action_info[0]][1])
	var a_team = 0
	var e_team = 1
	if team_holder[1][1] == true:
		a_team = 1
		e_team = 0
	
	for command in temp_commands:
		if command[0] == "creature_ani":
			command[2] = get_spot("a_0", a_team, e_team)
		elif command[0] == "creature_move":
			command[2] = get_spot("a_0", a_team, e_team)
			var is_negative = 1
			if a_team == 1:
				is_negative = -1
			#print(get_spot(command[3][0][0], a_team, e_team))
			command[3] = [get_spot(command[3][0][0], a_team, e_team).position.x + (command[3][0][1] * is_negative),get_spot(command[3][1][0], a_team, e_team).position.y + (command[3][1][1] * is_negative)]
		elif command[0] == "stat_change":
			command[2] = get_spot(command[2], a_team, e_team)
			command[3] = get_spot(command[3], a_team, e_team)
		elif command[0] == "rotate_creatures":
			if command[1] == "a":
				command[1] = a_team
			else:
				command[1] = e_team
	for t in temp_commands:
		future_commands.append(t)
	#["stomp", @Creature@2:<Node2D#36993762480>]
	#[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",20],["a_0",0]]],["creature_ani",false,"a_0","_attack1"],["creature_move",true,"a_0",[["e_0",0],["a_0",0]]],["take_damage","e_0","a_0",5],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",20],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]]

func get_spot(where, a_team, e_team):
	var what_to_return = team_holder[a_team][2][0]
	if where == "a_0":
		if team_holder[a_team][2].size() > 0:
			what_to_return = team_holder[a_team][2][0]
	elif where == "a_1":
		if team_holder[a_team][2].size() > 1:
			what_to_return = team_holder[a_team][2][1]
	elif where == "a_2":
		if team_holder[a_team][2].size() > 2:
			what_to_return = team_holder[a_team][2][2]
	elif where == "e_0":
		if team_holder[e_team][2].size() > 0:
			what_to_return = team_holder[e_team][2][0]
	elif where == "e_1":
		if team_holder[e_team][2].size() > 1:
			what_to_return = team_holder[e_team][2][1]
	elif where == "e_2":
		if team_holder[e_team][2].size() > 2:
			what_to_return = team_holder[e_team][2][2]
	elif where == "ma_0":
		what_to_return = battle_points[a_team][0]
	elif where == "ma_1":
		what_to_return = battle_points[a_team][1]
	elif where == "ma_2":
		what_to_return = battle_points[a_team][2]
	elif where == "me_0":
		what_to_return = battle_points[e_team][0]
	elif where == "me_1":
		what_to_return = battle_points[e_team][1]
	elif where == "me_2":
		what_to_return = battle_points[e_team][2]
	#print(what_to_return)
	return what_to_return

func capture_creature(team_being_captured):
	var capture_rng_array = ["emotion_team","hp_first","hp_first","hp_team","hp_team","hp_team","lvl_team"]
	var oppo_team = 0
	if team_being_captured == 0:
		oppo_team = 1
	var capture_win = true
	if team_holder[oppo_team][0][1].creatures.size() < 3:
		if team_holder[team_being_captured][0][0] != "pc" && team_holder[team_being_captured][0][0] != "npc":
			var capture_rng_type = capture_rng_array.pick_random()
			if capture_rng_type == "emotion_team":
				var mid_emotion = 0
				var counter = 0
				for creature in team_holder[oppo_team][2]:
					counter = counter + 1
					mid_emotion = mid_emotion + creature.emotion_scale
				if counter > 0:
					mid_emotion = mid_emotion / counter
					if mid_emotion >= 49:
						capture_win = true
			elif capture_rng_type == "hp_first":
				var oppo_hp = 1
				var tbc_hp = 1
				oppo_hp = team_holder[oppo_team][2][0].hp[0]/team_holder[oppo_team][2][0].hp[1]
				tbc_hp = team_holder[team_being_captured][2][0].hp[0]/team_holder[oppo_team][2][0].hp[1]
				if oppo_hp > tbc_hp:
					capture_win = true
			elif capture_rng_type == "hp_team":
				var oppo_hp = 1
				var tbc_hp = 1
				for creature in team_holder[oppo_team][2]:
					oppo_hp = oppo_hp + creature.hp[0]/creature.hp[1]
				for creature in team_holder[team_being_captured][2]:
					tbc_hp = tbc_hp + creature.hp[0]/creature.hp[1]
				if oppo_hp > tbc_hp:
					capture_win = true
			elif capture_rng_type == "lvl_team":
				var oppo_lvl = 1
				var tbc_lvl = 1
				for creature in team_holder[oppo_team][2]:
					oppo_lvl = oppo_lvl + creature.level[0] + creature.level[1]/100
				for creature in team_holder[team_being_captured][2]:
					tbc_lvl = tbc_lvl + creature.level[0] + creature.level[1]/100
				if oppo_lvl > tbc_lvl:
					capture_win = true
	if capture_win == true:
		var captured_creature = team_holder[team_being_captured][2][0]
		captured_creature.passive_facing = !captured_creature.passive_facing
		captured_creature.on_team_zero = !captured_creature.on_team_zero
		captured_creature.pc_owner = team_holder[oppo_team][0][1]
		#team_holder[oppo_team][0][1].creatures.append(captured_creature)
		#work happening twice
		team_holder[oppo_team][2].append(team_holder[team_being_captured][2].pop_front())
		

func next_command():
	if future_commands.size() <= 0:
		for t in team_holder:
			for c in t[2]:
				c.next_turn_triggers()
		if team_holder[0][2].size() == 0:
			end_battle(0)
		elif team_holder[1][2].size() == 0:
			end_battle(1)
		else:
			var new_current_team = 0
			if team_holder[0][1] == true:
				rotate_creatures(1)
			else:
				rotate_creatures(0)
			get_node("TurnTimer").start()
	else:
		var stored_command = future_commands.pop_front()
		if stored_command[0] == "creature_tp":
			#future_commands.append(["creature_tp",wait_for_this,creature_ref,[posx,posy]]
			stored_command[2].tp_to_pos(stored_command[3][0], stored_command[3][1])
		elif stored_command[0] == "creature_move":
			#future_commands.append(["creature_move",wait_for_this,creature_ref,[posx,posy]]
			stored_command[2].move_to_pos(stored_command[3][0], stored_command[3][1], stored_command[1])
		elif stored_command[0] == "creature_ani":
			#["creature_ani",wait_for_this,creature_ref,"_walk"]
			stored_command[2].play_ani(stored_command[3], stored_command[1])
		elif stored_command[0] == "creature_visible":
			#future_commands.append(["creature_visible",wait_for_this,creature_ref,true])
			stored_command[2].change_visible(stored_command[3])
		elif stored_command[0] == "stat_change":
			#["take_damage",creature_ref,creature_dealer,amount]
			["stat_change","health","a_0","a_0",-1]
			stored_command[2].stat_change(stored_command[3],stored_command[1],stored_command[4])
			next_command()
		elif stored_command[0] == "rotate_creatures":
			rotate_creatures(stored_command[1])
			next_command()
		elif stored_command[0] == "play_sound":
			get_node("BattleAudio").stream = load(stored_command[2])
			get_node("BattleAudio").play()
			next_command()
		#else:
		#	future_commands.pop_front()

func next_turn():
	var new_current_team = 0
	team_holder[0][1] = !team_holder[0][1]
	team_holder[1][1] = !team_holder[1][1]
	if team_holder[0][1] == true:
		new_current_team = 0
	else:
		new_current_team = 1
	
	if team_holder[new_current_team][0][0] == "pc":
		team_holder[new_current_team][0][1].linked_ui.enable_battle_ui(true,self,new_current_team)
		pass #pull up ui
	elif team_holder[new_current_team][0][0] == "npc":
		pass #tell that npc to decide their next move
	elif team_holder[new_current_team][0][0] == "wild":
		var action_info = [team_holder[new_current_team][2][0].known_moves.pick_random(),team_holder[new_current_team][2][0]]
		add_ability_commands(action_info)
		pass #get random move from the creature?
		next_command()
	#all these paths lead to use waiting on them to add things to future and call next

func rotate_creatures(which_team):
	if team_holder[which_team][2][0].stunned == true:
		team_holder[which_team][2][0].stat_change(team_holder[which_team][2][0], "stun", 0)
	else:
		team_holder[which_team][2].append(team_holder[which_team][2].pop_front())
		for c in team_holder[which_team][2].size():
			team_holder[which_team][2][c].creature_pos = [battle_points[which_team][c].position.x, battle_points[which_team][c].position.y]
			team_holder[which_team][2][c].play_ani("_walk", false, -1, true)

func creature_died(creature_ref):
	creature_ref.disable_phy(true)
	spawn_gore(creature_ref)
	if creature_ref.on_team_zero:
		for creature in team_holder[1][2]:
			creature.gain_xp(creature_ref.level[0]*2)
	elif !creature_ref.on_team_zero:
		for creature in team_holder[0][2]:
			creature.gain_xp(creature_ref.level[0]*2)
	team_holder[0][2].remove_at(team_holder[0][2].find(creature_ref))
	team_holder[1][2].remove_at(team_holder[1][2].find(creature_ref))

func spawn_gore(creature_ref):
	for i in creature_ref.cd.cd[creature_ref.creature_type]["gore_sprites"]:
		var rng_chunk = round(rng.randf_range(0, 8))
		if rng_chunk >= 3:
			var gore_init = load("res://Codes/MainCodes/gore_chunk.tscn").instantiate()
			self.add_child(gore_init)
			gore_init.get_node("Sprite2D").texture = load(i)
			var x_change = rng.randf_range(-5, 5)
			gore_init.position.x = creature_ref.position.x + x_change
			gore_init.position.y = creature_ref.position.y - 7
			gore_init.apply_impulse(Vector2(100,0), Vector2(0,100))

func spawn_blood(creature_ref,amount = 0):
	if amount == 0:
		amount = rng.randf_range(2, 10)
	for i in round(amount/2):
		var blood_init = load("res://Codes/MainCodes/blood_drop.tscn").instantiate()
		self.add_child(blood_init)
		var x_change = rng.randf_range(-5, 5)
		blood_init.position.x = creature_ref.position.x + x_change
		blood_init.position.y = creature_ref.position.y - 5
		blood_init.apply_impulse(Vector2(1,-100), Vector2(10,10))

func spawn_creature_labels():
	for t in team_holder:
		for c in t[2]:
			var cl_init = load("res://Codes/UIElements/creature_labels.tscn").instantiate()
			self.add_child(cl_init)
			cl_init.follow_creature(c)
			c.linked_label = cl_init
			creature_labels.append(cl_init)

func end_battle(winning_team):
	#print(winning_team)
	if team_holder[0][0][0] == "pc":
		team_holder[0][0][1].end_battle(self,true)
		team_holder[0][0][1].linked_ui.update_roster()
		#for c in team_holder[0][2]:
		#	c.get_node("CreatureLabels").queue_free()
	else:
		if team_holder[0][2].size() > 0:
			is_active = true
	if team_holder[1][0][0] == "pc":
		team_holder[1][0][1].end_battle(self,false)
		team_holder[1][0][1].linked_ui.update_roster()
		#for c in team_holder[1][2]:
		#	c.get_node("CreatureLabels").queue_free()
	else:
		if team_holder[0][2].size() > 0:
			is_active = true
	
	for bc in battle_cams:
		bc.mode = "follow_pc"
		#bc.cam_target_pos = [get_global_position().x,get_global_position().y]
		bc.cam_zoom = 1
	
	for t in team_holder:
		if t[0][0] == "pc" || t[0][0] == "npc":
			for creature in t[2].size():
				t[2][creature].visible = false
				self.remove_child(t[2][creature])
		for creature in t[2]:
			creature.reset_stats()
	
	team_holder = [
	[["empty",null,0],false,[]],
	[["empty",null,1],false,[]]
]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_turn_timer_timeout():
	for t in team_holder:
		for c in t[2].size():
			t[2][c].play_ani("_idle", false, -1, true)
	next_turn()
