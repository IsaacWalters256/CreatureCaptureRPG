extends Node2D



var locked = false
#var in_battle_ui = false

#var current_ani = "idle"
#var current_env_area = null

var creature_type = "K"
var unique_name = ""
var current_emotion = "happy"
var emotion_scale = 50
var passive_facing = true
var description = "A Generi is a creature :)"
var pc_owner = null

var creature_pos = [0,0]
var waiting_on_move = false
var shake_offset = 0.01
var delta_speed = 100
var speed = [.2,.2]
var on_team_zero = true

var waiting_on_ani = [false,-1]
var linked_label = null

@onready var cd = get_node("CreatureDictionary")

var level = [0,0]
var hp = [0,0]
var attack = [0,0]
var defence = [0,0]
var bleed = [0,0]
var poison = [0,0]
var fire = [0,0]
var stunned = false

var known_moves = []
var levels_chosen_upto = 0
var dead = false

var pui_image = "res://Sprites/Creatures/PUICreatureRoster.png"

func stat_change(creature_ref, stat_type, change_amount):
	pass#stat_change(stored_command[3],stored_command[1],stored_command[4])
	
	if typeof(change_amount) == TYPE_ARRAY:
		change_amount = change_amount.pick_random()
	
	if stat_type == "health":
		if change_amount <= 0:
			change_amount = change_amount * -1
			var damage_to_do = 0
			if creature_ref:
				damage_to_do = (change_amount + creature_ref.attack[0]) - defence[0]
			else:
				damage_to_do = (change_amount) - defence[0]
			if damage_to_do <= 0:
				damage_to_do = 1
			damage_to_do = damage_to_do + round(bleed[0]*0.5)
			hp[0] = hp[0] - damage_to_do
			get_parent().spawn_blood(self,damage_to_do)
		else:
			hp[0] = hp[0] + change_amount
			if hp[0] > hp[1]:
				hp[0] = hp[1]
		if poison[0] > 0:
			hp[0] = hp[0] - poison[0] - 2
			poison[0] = round(poison[0]/1.5)
			poison[0] = poison[0] - 1
			if poison[0] < 0:
				poison[0] = 0
		if hp[0] <= 0:
			died()
	elif stat_type == "attack":
		attack[0] = attack[0] + change_amount
		if attack[0] < 0:
			attack[0] = 0
		elif attack[0] > 30:
			attack[0] = 30
	elif stat_type == "defence":
		defence[0] = defence[0] + change_amount
		if defence[0] < 0:
			defence[0] = 0
		elif defence[0] > 20:
			defence[0] = 20
	elif stat_type == "bleed":
		bleed[0] = bleed[0] + change_amount
		if bleed[0] < 0:
			bleed[0] = 0
	elif stat_type == "poison":
		poison[0] = poison[0] + change_amount
		if poison[0] < 0:
			poison[0] = 0
	elif stat_type == "fire":
		fire[0] = fire[0] + change_amount
		if fire[0] < 0:
			fire[0] = 0
	elif stat_type == "stun":
		if change_amount == 1:
			stunned = true
			get_node("StunStars").play()
			get_node("StunStars").visible = true
		else:
			stunned = false
			get_node("StunStars").stop()
			get_node("StunStars").visible = false

func gain_xp(amount): #2,4,6,8,10
	level[1] = level[1] + amount
	print("gained " + str(amount))
	if level[1] >= cd.cd["xp_for_level"][level[0]]:
		level[1] = level[1] - cd.cd["xp_for_level"][level[0]]
		level[0] = level[0] + 1
		print("level " + str(level[0]))
		choose_level_up(randi() % cd.cd[creature_type]["levels"][level[0]].size()-1)
		#get stats
		#reset_stats_to_level()

func reset_stats_to_level():
	cd = get_node("CreatureDictionary")
	for l in level[0]:
		hp[1] = hp[1] + cd.cd[creature_type]["stats"]["hp"][l]
		attack[1] = attack[1] + cd.cd[creature_type]["stats"]["attack"][l]
		defence[1] = defence[1] + cd.cd[creature_type]["stats"]["defence"][l]
		bleed[1] = bleed[1] + cd.cd[creature_type]["stats"]["bleed"][l]
		poison[1] = poison[1] + cd.cd[creature_type]["stats"]["poison"][l]
		fire[1] = fire[1] + cd.cd[creature_type]["stats"]["fire"][l]
		
		choose_level_up(randi() % cd.cd[creature_type]["levels"][l].size()-1)#remove this
	#known_moves = cd.cd[creature_type]["levels"][level[0]]
	if known_moves.size() == 0:
		known_moves = ["squeak"]

func died():
	if !dead:
		dead = true
		self.visible = false
		if pc_owner:
			pc_owner.creatures.remove_at(pc_owner.creatures.find(self))
			pc_owner.dead_creatures.append(self)
		get_parent().creature_died(self)
		if linked_label:
			get_parent().creature_labels.remove_at(get_parent().creature_labels.find(linked_label))
			linked_label.queue_free()
	else:
		dead = true

func disable_phy(dis):
	get_node("StaticBody2D/CollisionShape2D").set_deferred("disabled",dis)

func choose_level_up(choice):
	cd = get_node("CreatureDictionary")
	var chosen_option = cd.cd[creature_type]["levels"][levels_chosen_upto][choice]
	#current_level_choices.append(choice)
	#print(chosen_option)
	levels_chosen_upto = levels_chosen_upto + 1
	if chosen_option == "hp_boost":
		hp[1] = hp[1] + 14
	elif chosen_option == "attack_boost":
		attack[1] = attack[1] + 1
	elif chosen_option == "defence_boost":
		defence[1] = defence[1] + 1
	elif chosen_option == "none":
		pass
	else:
		known_moves.append(chosen_option)

func init_creature(type,new_level,game_ref):
	creature_type = type
	level[0] = new_level
	levels_chosen_upto = 0
	reset_stats_to_level()
	if game_ref.unique_creature_names.size() > 0:
		var rng_game_name = randi() % game_ref.unique_creature_names.size()
		unique_name = game_ref.unique_creature_names[rng_game_name]
		game_ref.unique_creature_names.remove_at(rng_game_name)
	else:
		unique_name = "Naming Error"
	#unique_name = new_name
	creature_pos = [self.position.x,self.position.y]
	reset_stats()

func reset_stats():
	hp[0] = hp[1]
	attack[0] = attack[1]
	defence[0] = defence[1]
	bleed[0] = bleed[1]
	poison[0] = poison[1]
	fire[0] = fire[1]
	stunned = false

func next_command():
	pass

func next_turn_triggers():
	if fire[0] > 0:
		stat_change(null, "health", -round(fire[0]/2))#remove it doing self damage?
		stat_change(null, "fire", -1)
		get_node("FireSprite").visible = true
		get_node("FireSprite/Timer").start()
	if creature_type == "Octoalien":#prob bad but idk
		if !dead:
			stat_change(null, "health", 1)

func play_ani(new_ani, waiting, waiting_frame = -1, no_command = false):
	get_node("AnimatedSprite2D").frame = 0
	get_node("AnimatedSprite2D").play(creature_type + new_ani)
	if !no_command:
		if get_node("AnimatedSprite2D").animation != creature_type + new_ani:
			get_parent().next_command()
		else:
			waiting_on_ani = [waiting, waiting_frame]
			if waiting_on_ani[0] == false:
				get_parent().next_command()

func tp_to_pos(nxp, nyp):
	self.position.x = nxp
	self.position.y = nyp
	creature_pos = [nxp,nyp]
	get_parent().next_command()
	if self.position.y > 0:
		self.z_index = 3
	elif self.position.y < 0:
		self.z_index = 0

func move_to_pos(nxp, nyp, waiting):
	if waiting == true:
		waiting_on_move = true
	else:
		waiting_on_move = false
		get_parent().next_command()
	creature_pos = [nxp,nyp]

func change_visible(turn_visible):
	self.visible = turn_visible
	get_parent().next_command()


func _physics_process(delta):
	if self.position.x < creature_pos[0] - shake_offset:
		self.position.x = self.position.x + (speed[0] * delta * delta_speed)
		get_node("AnimatedSprite2D").flip_h = false
	elif self.position.x > creature_pos[0] + shake_offset:
		self.position.x = self.position.x - (speed[0] * delta * delta_speed)
		get_node("AnimatedSprite2D").flip_h = true
	
	if self.position.y < creature_pos[1] - shake_offset:
		self.position.y = self.position.y + (speed[0] * delta * delta_speed)
		if self.position.y > 0:
			self.z_index = 3
	elif self.position.y > creature_pos[1] + shake_offset:
		self.position.y = self.position.y - (speed[0] * delta * delta_speed)
		if self.position.y < 0:
			self.z_index = 0
	
	
	
	if self.position.y > creature_pos[1] - shake_offset && self.position.y < creature_pos[1] + shake_offset && self.position.x > creature_pos[0] - shake_offset && self.position.x < creature_pos[0] + shake_offset:
		get_node("AnimatedSprite2D").flip_h = !passive_facing
		if waiting_on_move:
			waiting_on_move = false
			get_parent().next_command()



func _on_animated_sprite_2d_frame_changed():
	if waiting_on_ani[0] == true:
		if waiting_on_ani[1] != -1:
			if get_node("AnimatedSprite2D").frame == waiting_on_ani[1]:
				get_parent().next_command()


func _on_animated_sprite_2d_animation_finished():
	if waiting_on_ani[0] == true:
		get_parent().next_command()


func _on_timer_timeout():
	get_node("FireSprite").visible = false
