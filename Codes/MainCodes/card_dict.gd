extends Node

#This is a refrence for diffrent cards
#they are all made into nodes on game start so that if a trigger is in hand it triggers
#have diffrent parent nodes (or arrays, maybe a dict of arrays) containing nodes of each card
#each card has a revealed property (array with player numbers) so that player knows wehre the card is when looking int he deck
#this adds nodes of its triggers and passives and such (no real passives, just triggers) if something grows depernding on number of enemies, there are seperate triggers for enemy placed and enemy removed
#then when a trigger would happen, the game sends to each cards 'happening' and the creature checks if it has that trigger, and those triggers are resolved in a que of game actions..
#	would need a case for something getting removed by a diffrent trigger before it triggers

@onready var main_art = "res://Sprites/MiniMonsters/ElementalMonsters.png"

var cd = {
	"SpiritOfSwindling": {
		"art_sheet": "res://Sprites/MiniMonsters/ElementalMonsters.png",
		"frame": 12,
		"color": 32,
		"cost": ["red","red","none","none","none","none","none"],
		"gives": ["red","none","none","none","none","none","none"],
		"power": 1,
		"text": "blah blah blah",
		"triggers": [
			["on_play","select_creature","destroy_selection"]
		]
	}
}
