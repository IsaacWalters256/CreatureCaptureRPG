extends Node2D

var player_characters = []
var battle_spot = null

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func pass_player_info(info, self_ref):
	for p in info[0].size():
		var pc_inst = load("res://Codes/MainCodes/player_character_1.tscn").instantiate()
		pc_inst.player_number = p
		pc_inst.control_scheme = info[0][p]
		pc_inst.position.x = p*25
		get_node("GameWorld").add_child(pc_inst)
		player_characters.append(pc_inst)
		pc_inst.get_node("PlayerMI").linked_ui = self_ref.puis[p]
		self_ref.puis[p].linked_player = pc_inst.get_node("PlayerMI")
		pc_inst.get_node("PlayerMI").create_player_info()

var unique_creature_names = [
	"Oh Baby", "Tripple Time", "Tom", "Deadly Lazer", "Squishy Brick", "Soft Lemon", "hello there", "Tester Rester", "lil butt", "Clay Bones", "Dirty Deeds", "Deer to me", " :) ", "Mittens", "Betsy","Timithbee","Real eyezed", "Dr.Hit'n'Run","Super O","Fredrickbob","Tom's Cousin","Look behind u","4 Sale","U UGLY","Chinatown","Silver Fish","Comb-over","Wet Water","Quick Snilver","Bottled Sponge","Lerery","Gormm","Youre mam","That other one","John Smith","Johananagiosphere","Nuy Nio","Neko UwU","Some guys dog","Isaiah's Pet","VHS Muncher","Shiny :O","Salt","Pepper","Xena's Spirit","Dr. Dew", "Fool Hearty", "Strong Tramp", "LIIL", "EeE", "OvO", "look @ him", "lil guy", "ma boi", "Travis", "the other 1", "stronger?", "NeT", "behind you", "Seconds", "Breakfast", "Freddy", "Taffy", "Squeazy", "Fake Card", "Mouse", "Laggo", "3:8", "2x4", "Uh Oh", "Top Ropes", "Jump'n'Dump", "EEEzY"
]


func _on_timer_timeout():
	if true:
		var battle_ref = get_node("GameWorld/MTTown1/EnvInterCreatureBattle11")
		for p in player_characters:
			if p.get_node("PlayerMI").current_battle:
				p.get_node("PlayerMI").current_battle.end_battle(1)
				p.position.x = battle_ref.position.x
				p.position.y = battle_ref.position.y - 30
				p.get_node("PlayerMI").linked_ui.linked_camera.position = battle_ref.position
		battle_ref.is_active = false
		battle_ref.team_holder[0][0][0] = "pc"
		battle_ref.team_holder[0][0][1] = player_characters[0].get_node("PlayerMI")
		player_characters[0].position.x = battle_ref.position.x
		player_characters[0].position.y = battle_ref.position.y - 30
		player_characters[0].get_node("PlayerMI").linked_ui.linked_camera.position = battle_ref.position
		battle_ref.team_holder[0][2] = player_characters[0].get_node("PlayerMI").creatures
		
		battle_ref.team_holder[1][0][0] = "pc"
		battle_ref.team_holder[1][0][1] = player_characters[1].get_node("PlayerMI")
		player_characters[1].position.x = battle_ref.position.x
		player_characters[1].position.y = battle_ref.position.y - 60
		player_characters[1].get_node("PlayerMI").linked_ui.linked_camera.position = battle_ref.position
		battle_ref.team_holder[1][2] = player_characters[1].get_node("PlayerMI").creatures
		
		for creature in battle_ref.team_holder[0][2]:
			creature.on_team_zero = true
		for creature in battle_ref.team_holder[1][2]:
			creature.on_team_zero = false
		
		battle_ref.start_battle()
