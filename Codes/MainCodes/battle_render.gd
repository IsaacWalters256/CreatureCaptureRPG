extends Node2D

@onready var cd = get_node("CardDict").cd
var opp

var stage = "making_decks"

func _ready() -> void:
	pass # Replace with function body.
func _process(delta: float) -> void:
	pass

func start(player_info,opp_info):
	get_node("Opp/Character").add_child(opp_info.instantiate())
	opp = get_node("Opp/Character").get_children()[0]
	
	create_deck(player_info[2],true,load("res://Codes/CardBackings/player_back.tscn"))
	create_deck(opp.deck_info,false,opp.card_back)

func create_deck(deck_array,is_player,backing):
	var summon_spot = get_node("Opp/Deck")
	if is_player:
		summon_spot = get_node("Player/Deck")
	var deck_spawning_tween = get_tree().create_tween()
	var x_delay = 1
	deck_array.shuffle()
	for c in deck_array:
		deck_spawning_tween.tween_callback(self.create_card.bind(c,is_player,backing)).set_delay(x_delay)
		if x_delay > 0.1:
			x_delay = x_delay * 0.9
	deck_spawning_tween.tween_callback(self.deck_finished)

func deck_finished():
	if stage == "making_decks":
		stage = "making_deck"
	elif stage == "making_deck":
		stage = "drawing_life_cards"
		
		draw_starting_cards()

func draw_starting_cards():
	var starting_card_tween = get_tree().create_tween()
	for c in 7:#0-6
		starting_card_tween.tween_callback()
		
		
		get_node("Player/Deck").get_children()[0].flip_card(true,true)
		get_node("Player/Deck").get_children()[0].flip_card(true,true)
		move_card(get_node("Player/Deck").get_children()[0],get_node("Player/Hand"))
		move_card(get_node("Opp/Deck").get_children()[0],get_node("Opp/Hand"))

func move_card(card,to):#which card to draw (player hand ect
	remove_child(card)
	
	to.add_child(card)

func create_card(type,is_player,backing):
	var new_card = load("res://Codes/MainCodes/card.tscn").instantiate()
	var deck_pos = get_node("Opp/Deck")
	var starting_pos = get_node("Opp/NewCard")
	if is_player:
		deck_pos = get_node("Player/Deck")
		starting_pos = get_node("Player/NewCard")
	new_card.position = starting_pos.position
	deck_pos.add_child(new_card)
	new_card.start(cd[type],backing)

func tween_command():
	pass
	#takes a node like a card, the what its doing, and a seperate node that has those traits and does it
