extends Node

var linked_ui = null
var buynsells = 15

var check_point
var buttons_can_press = {
	"A": null,
	"B": null,
	"X": null,
	"Y": null
}

var creatures = []
var dead_creatures = []

#var current_interactable = "K"
#var current_interactable_ref
#var is_interacting = [false,0]
var current_battle = null

#var creatures = []
#var dead_creatures = []#array of the last 10 creatures on this players team who have died


func add_new_creature(creature_ref):
	if creatures.size() < 6:
		creatures.append(creature_ref)
	linked_ui.get_node("PUICreatureRoster").roster_updated(creatures)


func create_player_info():
	check_point = [get_parent().position.x,get_parent().position.y]
	linked_ui.update_money(buynsells)
	back_to_checkpoint()

func start_battle(battle_ref, left_side):
	get_parent().locked = true
	get_parent().motion.x = 0
	get_parent().current_speed = 0
	get_parent().passive_facing = left_side
	if left_side:
		get_parent().movement_train.append(battle_ref.get_global_position().x - 160)
	else:
		get_parent().movement_train.append(battle_ref.get_global_position().x + 160)
	current_battle = battle_ref
	linked_ui.enable_walk_ui(false)
	#linked_ui.enable_battle_ui(true)

func end_battle(battle_ref, left_side):
	get_parent().locked = false
	linked_ui.enable_walk_ui(true)
	current_battle = null

func area_triggered(area, is_entered):
	if area.get_parent().what_is == "env_area":
		if is_entered:
			get_parent().current_env_area = area.get_parent()
	elif area.get_parent().what_is == "trap_battle_area":
		pass
	elif area.get_parent().what_is == "interactable":
		if area.get_parent().is_active == true:
			if is_entered == true:
				if buttons_can_press["A"] == null:
					buttons_can_press["A"] = area.get_parent()
					linked_ui.activate_intera("A",true,area.get_parent())
				elif buttons_can_press["B"] == null:
					buttons_can_press["B"] = area.get_parent()
					linked_ui.activate_intera("B",true,area.get_parent())
				elif buttons_can_press["X"] == null:
					buttons_can_press["X"] = area.get_parent()
					linked_ui.activate_intera("X",true,area.get_parent())
				elif buttons_can_press["Y"] == null:
					buttons_can_press["Y"] = area.get_parent()
					linked_ui.activate_intera("Y",true,area.get_parent())
		if is_entered == false:
			if buttons_can_press["A"] == area.get_parent():
				buttons_can_press["A"] = null
				linked_ui.activate_intera("A",false,area.get_parent())
			elif buttons_can_press["B"] == area.get_parent():
				buttons_can_press["B"] = null
				linked_ui.activate_intera("B",false,area.get_parent())
			elif buttons_can_press["X"] == area.get_parent():
				buttons_can_press["X"] = null
				linked_ui.activate_intera("X",false,area.get_parent())
			elif buttons_can_press["Y"] == area.get_parent():
				buttons_can_press["Y"] = null
				linked_ui.activate_intera("Y",false,area.get_parent())

func interact_with_inter(inter_ref):
	inter_ref.inter_acta(self, linked_ui.player_number)
	

func inter_button_pressed(which_inter, is_true):
	if is_true:
		if buttons_can_press[which_inter] != null:
			interact_with_inter(buttons_can_press[which_inter])

func back_to_checkpoint():
	if get_parent().locked == false:
		get_parent().position.x = check_point[0]
		get_parent().position.y = check_point[1]

func _on_respawn_timer_timeout():
	back_to_checkpoint()
