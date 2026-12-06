extends Node2D

var player_type = "basic"
var player_deck = []
var mana_type = "basic"

func _ready() -> void:
	start("basic")

func start(starting_build):
	player_type = starting_build
	player_deck = starting_builds[player_type]
	
	
	get_node("BattleRender").start([player_type,mana_type,player_deck],load("res://Codes/NPCAi/axe_knight_ai.tscn"))



var starting_builds = {
	"basic": ["SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling","SpiritOfSwindling"]
}

#location?

#npcs that spawn at each location, when defeated it removes them from all and moves them into hell?

#var unique_creature_names = [
#	"Oh Baby", "Tripple Time", "Tom", "Deadly Lazer", "Squishy Brick", "Soft Lemon", "hello there", "Tester Rester", "lil butt", "Clay Bones", "Dirty Deeds", "Deer to me", " :) ", "Mittens", "Betsy","Timithbee","Real eyezed", "Dr.Hit'n'Run","Super O","Fredrickbob","Tom's Cousin","Look behind u","4 Sale","U UGLY","Chinatown","Silver Fish","Comb-over","Wet Water","Quick Snilver","Bottled Sponge","Lerery","Gormm","Youre mam","That other one","John Smith","Johananagiosphere","Nuy Nio","Neko UwU","Some guys dog","Isaiah's Pet","VHS Muncher","Shiny :O","Salt","Pepper","Xena's Spirit","Dr. Dew", "Fool Hearty", "Strong Tramp", "LIIL", "EeE", "OvO", "look @ him", "lil guy", "ma boi", "Travis", "the other 1", "stronger?", "NeT", "behind you", "Seconds", "Breakfast", "Freddy", "Taffy", "Squeazy", "Fake Card", "Mouse", "Laggo", "3:8", "2x4", "Uh Oh", "Top Ropes", "Jump'n'Dump", "EEEzY"
#]
