extends Node2D

var control_scheme = "press_unpress"#click_and_drag
var player_number = 0
var linked_player = null
var linked_camera = null
var active_intra = []
var stored_pos = []
var temp_battle_storage = [null,0]
var mode = "none"


func _ready():
	pass

func update_roster():
	get_node("PUICreatureRoster").roster_updated(linked_player.creatures)



func enable_walk_ui(enabled_true):
	get_node("InterDells").visible = enabled_true
	get_node("PUICreatureRoster").visible = enabled_true
	mode = "none"
	#current_battle_ref = null

func enable_battle_ui(enabled_true,battle_ref,current_team):
	
	get_node("BattleUI").visible = enabled_true
	get_node("BattleUI").ui_active = enabled_true
	if enabled_true == false:
		mode = "none"
	elif enabled_true == true:
		mode = "bui"
		get_node("BattleUI").reset_bui()
		temp_battle_storage = [battle_ref,current_team]
		get_node("BattleUI").temp_battle_storage = temp_battle_storage
		
		get_node("BattleUI").update_creature_ref_options(["self","self","self","self","self","self"])#"none"
		get_node("BattleUI").render_bui()
		get_node("BattleUI").get_node("BodyLabel").text = get_node("BattleUI").bui_options[get_node("BattleUI").bui_options.size()-1][0][3]



func activate_intera(cor_button,to_activate,area_ref):
	if linked_player.get_parent().locked == false:
		if to_activate:
			get_node("InterDells/" + cor_button).stored_ref = area_ref
			active_intra.append(get_node("InterDells/" + cor_button))
			get_node("InterDells/" + cor_button).get_node("ButtonSprite").texture = load("res://Sprites/UIElements/Buttons/Buttons" + cor_button +".png")
			get_node("InterDells/" + cor_button).get_top_bot_text()
			get_node("InterDells/" + cor_button).visible = true
		else:
			for aint in active_intra:
				if aint == get_node("InterDells/" + cor_button):
					active_intra.remove_at(active_intra.find(aint))
			get_node("InterDells/" + cor_button).visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	for aint in active_intra:
		aint.position.x = (stored_pos[1][0]/2)# + ((aint.stored_ref.get_parent().position.x + aint.stored_ref.get_parent().get_parent().position.x) - linked_player.position.x)# / 2

func update_money(new_balance):
	get_node("MoneyLabel").text = str(new_balance) + " buy'n'sells"

func render_ui(pos_x_y,length_x_y):
	stored_pos.append(pos_x_y)
	stored_pos.append(length_x_y)
	
	#pos_x_y [split_pos_x[sc],split_pos_y[sc]]
	#length_x_y [split_size_x[sc],split_size_y[sc]]
	self.position.x = pos_x_y[0]
	self.position.y = pos_x_y[1]
	
	get_node("InterDells").position.y = length_x_y[1]/2
	
	get_node("MoneyLabel").position.x = pos_x_y[0] + length_x_y[0] - 60
	update_money(linked_player.buynsells)


func ui_button_pressed(button_type):
	
	if mode == "bui":
		get_node("BattleUI").ui_button_pressed(button_type)
	elif mode == "roster":
		get_node("PUICreatureRoster").ui_button_pressed(button_type)
	else:
		if button_type == "Select":
			if mode == "roster":
				mode = "none"
				get_node("PUICreatureRoster").turn_ui(false)
			elif mode == "none":
				mode = "roster"
				get_node("PUICreatureRoster").turn_ui(true)
				
	#elif mode == dialog
	#get_node(dialogui).new_input(button)
