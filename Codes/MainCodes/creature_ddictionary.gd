extends Node

#creature name as the key
#sprite into: which sheet, and frame #
#remove levels? have it be based on cooking to give it stats and they start with their moves
#remove how we currently capture creatures, incorperate a diffrent mechanic you use later on?
	#maybe giving them diffrent foods depending on what they like
#food they like: diffrent foods increase diffrent stats if the creature is happy
#a certain creature might not like defence foods so to raise its defence you need to make it happy
#They don't explode on death or die, they return to the ethral realm for resummoning
#maybe summoning one of your creatures is a move? simular to mtg or yuugio
#so it's not about raising their stats at all, its more like a deckbuilder game and you are trying to draw the ones you want

var cd = {
	"xp_for_level": [1,4,8,12,16,20,100000],#6 is current max?
	"Generi": {
		"stats": {
			"hp": [15,8,5,5,5,5,5,5],
			"attack": [0,0,0,1,1,1,2,2],
			"defence": [0,0,1,0,1,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["stomp"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"],["p_powder","bite"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreGeneri1.png","res://Sprites/Creatures/Gore/GoreGeneri2.png","res://Sprites/Creatures/Gore/GoreGeneri3.png","res://Sprites/Creatures/Gore/GoreGeneri4.png"]
	},
	"Rabbit": {
		"stats": {
			"hp": [6,8,2,4,6,8,10,12],
			"attack": [0,0,0,1,1,2,2,2],
			"defence": [0,0,0,0,1,1,2,2],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},
		"levels": [["squeak"],["hp_boost"],["stomp","hp_boost"],["hp_boost"],["hp_boost"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreRabbit1.png","res://Sprites/Creatures/Gore/GoreRabbit2.png","res://Sprites/Creatures/Gore/GoreRabbit3.png"]
	},
	"Rat": {
		"stats": {
			"hp": [2,2,2,2,2,3,4,4],
			"attack": [0,0,0,0,0,0,1,1],
			"defence": [0,0,0,0,1,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [1,0,-1,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},
		"levels": [["squeak"],["none"],["nibble","hp_boost"],["attack_boost"],["none"],["none"],["none"]],
		"gore_sprites": ["res://Sprites/Creatures/Rat1.png"]
	},
	"Bat": {
		"stats": {
			"hp": [12,8,4,4,4,4,4,4],
			"attack": [0,0,1,1,1,2,2,2],
			"defence": [0,0,0,0,1,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["scratch"],["squeak"],["hp_boost","attack_boost"],["p_powder","nibble"],["bite"],["hp_boost","attack_boost"],["attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreBat1.png","res://Sprites/Creatures/Gore/GoreBat2.png","res://Sprites/Creatures/Gore/GoreBat3.png","res://Sprites/Creatures/Gore/GoreBat4.png"]
	},
	"Ladybug": {
		"stats": {
			"hp": [15,8,4,4,4,3,3,3],
			"attack": [0,0,1,1,1,1,2,2],
			"defence": [0,1,1,0,0,2,2,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["stomp"],["attack_boost","defence_boost"],["p_powder","cheer_lead"],["attack_boost","defence_boost"],["ground_pound","evade"],["hp_boost","attack_boost","defence_boost"],["attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreLadybug1.png","res://Sprites/Creatures/Gore/GoreLadybug2.png","res://Sprites/Creatures/Gore/GoreLadybug3.png","res://Sprites/Creatures/Gore/GoreLadybug4.png"]
	},
	"Lightsnake": {
		"stats": {
			"hp": [15,8,5,5,5,4,4,4],
			"attack": [0,0,1,1,1,1,2,2],
			"defence": [0,0,0,0,0,1,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["laser"],["attack_boost","hp_boost"],["blind","confuse"],["attack_boost","hp_boost"],["evade","fry"],["hp_boost","attack_boost","defence_boost"],["attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreLightSnake1.png","res://Sprites/Creatures/Gore/GoreLightSnake2.png","res://Sprites/Creatures/Gore/GoreLightSnake3.png","res://Sprites/Creatures/Gore/GoreLightSnake4.png"]
	},
	"Snail": {
		"stats": {
			"hp": [12,10,3,3,3,2,2,2],
			"attack": [0,0,0,0,0,1,1,1],
			"defence": [5,2,2,2,2,1,1,1],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["stomp"],["hp_boost","attack_boost"],["toxic_bubbles"],["hp_boost","attack_boost"],["ground_pound","ready"],["hp_boost","attack_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreSnail1.png","res://Sprites/Creatures/Gore/GoreSnail2.png","res://Sprites/Creatures/Gore/GoreSnail3.png","res://Sprites/Creatures/Gore/GoreSnail4.png"]
	},
	"Wasp": {
		"stats": {
			"hp": [12,10,5,5,5,5,5,5],
			"attack": [0,1,1,2,2,3,1,1],
			"defence": [0,0,0,0,0,0,0,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["scratch"],["hp_boost","attack_boost"],["sting","evade"],["hp_boost","attack_boost"],["toxic_bubbles","flamethrower","bite"],["hp_boost","attack_boost"],["hp_boost","attack_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreWaspl1.png","res://Sprites/Creatures/Gore/GoreWaspl2.png","res://Sprites/Creatures/Gore/GoreWaspl3.png","res://Sprites/Creatures/Gore/GoreWaspl4.png"]
	},
	"Worm": {
		"stats": {
			"hp": [25,10,10,10,5,5,5,5],
			"attack": [-2,0,0,1,1,0,1,1],
			"defence": [-1,0,1,0,1,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["stomp"],["hp_boost","attack_boost","defence_boost"],["ready","evade"],["hp_boost"],["blind","confuse","defence_boost"],["hp_boost"],["hp_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreWorm1.png","res://Sprites/Creatures/Gore/GoreWorm2.png","res://Sprites/Creatures/Gore/GoreWorm3.png","res://Sprites/Creatures/Gore/GoreWorm4.png"]
	},
	"Capture Bot": {
		"stats": {
			"hp": [18,6,6,7,7,7,7,5],
			"attack": [0,0,0,0,0,0,0,0],
			"defence": [2,1,1,2,1,1,2,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["vacuum"],["restrain"],["ready","evade"],["hp_boost"],["blind","confuse","defence_boost"],["hp_boost"],["hp_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreCaptureBot1.png","res://Sprites/Creatures/Gore/GoreCaptureBot2.png","res://Sprites/Creatures/Gore/GoreCaptureBot3.png","res://Sprites/Creatures/Gore/GoreCaptureBot4.png"]
	},
	"Dragonfly": {
		"stats": {
			"hp": [14,2,2,3,3,3,3,3],
			"attack": [1,0,1,2,2,2,2,1],
			"defence": [3,0,1,2,2,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["evade"],["confuse","blind"],["scratch"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreDragonfly1.png","res://Sprites/Creatures/Gore/GoreDragonfly2.png","res://Sprites/Creatures/Gore/GoreDragonfly3.png"]
	},
	"Shell Crab": {
		"stats": {
			"hp": [24,0,4,4,3,3,3,3],
			"attack": [0,1,1,1,0,0,1,1],
			"defence": [2,1,1,1,1,1,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["ready","p_powder"],["laser","flamethrower","fry"],["hp_boost","attack_boost","defence_boost"],["cheer_lead","confuse"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreShellCrab1.png","res://Sprites/Creatures/Gore/GoreShellCrab2.png","res://Sprites/Creatures/Gore/GoreShellCrab3.png"]
	},
	"Octoalien": {
		"stats": {
			"hp": [10,10,10,7,7,7,5,5],
			"attack": [0,1,1,2,2,3,1,1],
			"defence": [1,2,1,1,1,1,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["nibble","sting"],["hp_boost","attack_boost","defence_boost"],["restrain","evade"],["hp_boost","attack_boost","defence_boost"],["blind","confuse"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreOctoalien1.png","res://Sprites/Creatures/Gore/GoreOctoalien2.png","res://Sprites/Creatures/Gore/GoreOctoalien3.png","res://Sprites/Creatures/Gore/GoreOctoalien4.png"]
	},
	"Fairy": {
		"stats": {
			"hp": [14,2,2,3,3,3,3,3],
			"attack": [0,0,0,0,0,0,0,0],
			"defence": [3,0,1,2,2,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"     
		"levels": [["confuse"],["hp_boost","defence_boost"],["blind"],["cheer_lead"],["mark_for_death"],["hp_boost","attack_boost","defence_boost"],["hp_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreFairy1.png","res://Sprites/Creatures/Gore/GoreFairy2.png"]
	},
	
	
	"Illumanati": {
		"stats": {
			"hp": [25,6,6,6,6,6,6,6],
			"attack": [3,2,1,1,1,1,1,1],
			"defence": [3,2,1,0,1,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["stomp"],["hp_boost","attack_boost","defence_boost"],["fry","laser","sting"],["ground_pound","scratch"],["confuse","ready"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreIllumanati1.png","res://Sprites/Creatures/Gore/GoreIllumanati2.png","res://Sprites/Creatures/Gore/GoreIllumanati3.png","res://Sprites/Creatures/Gore/GoreIllumanati4.png"]
	},
	"Spore Core": {
		"stats": {
			"hp": [35,7,7,7,7,6,6,6],
			"attack": [2,2,1,1,1,1,1,1],
			"defence": [0,0,0,0,0,0,0,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost"
		"levels": [["stomp"],["ground_pound"],["toxic_bubbles"],["nibble","confuse"],["hp_boost","attack_boost"],["hp_boost","attack_boost"],["hp_boost","attack_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreSporeCore1.png","res://Sprites/Creatures/Gore/GoreSporeCore2.png","res://Sprites/Creatures/Gore/GoreSporeCore3.png","res://Sprites/Creatures/Gore/GoreSporeCore4.png","res://Sprites/Creatures/Gore/GoreSporeCore4.png","res://Sprites/Creatures/Gore/GoreSporeCore4.png"]
	},
	"Tombstone": {
		"stats": {
			"hp": [25,6,6,6,6,6,6,6],
			"attack": [3,2,1,1,1,1,1,1],
			"defence": [3,2,1,0,1,0,1,0],
			"bleed": [0,0,0,0,0,0,0,0],
			"poison": [0,0,0,0,0,0,0,0],
			"fire": [0,0,0,0,0,0,0,0],
		},#"hp_boost","attack_boost","defence_boost" 
		"levels": [["underworld_reach"],["hp_boost","attack_boost","defence_boost"],["mark_for_death"],["haunting"],["worthy_sacrifice"],["hp_boost","attack_boost","defence_boost"],["hp_boost","attack_boost","defence_boost"]],
		"gore_sprites": ["res://Sprites/Creatures/Gore/GoreTombstone1.png","res://Sprites/Creatures/Gore/GoreTombstone1.png","res://Sprites/Creatures/Gore/GoreTombstone2.png","res://Sprites/Creatures/Gore/GoreTombstone3.png","res://Sprites/Creatures/Gore/GoreTombstone4.png"]
	},
}
