extends Node2D

var linked_creature = null

func update_labels():
	get_node("NameLabel").text = linked_creature.creature_type + " - " + linked_creature.unique_name
	get_node("LevelLabel").text = "Level " + str(linked_creature.level[0]) + " and " + linked_creature.current_emotion
	get_node("StaticPicture").texture = load(get_picture(linked_creature.creature_type))
	if linked_creature.level[0] > linked_creature.levels_chosen_upto:
		get_node("LevelUpChoiceSprite").visible = true
	else:
		get_node("LevelUpChoiceSprite").visible = false

func get_picture(creature):
	var r_var = "res://Sprites/Creatures/RabbitWalk1.png"
	
	if creature == "Generi":
		r_var = "res://Sprites/Creatures/GeneriWalk1.png"
	elif creature == "Bat":
		r_var = "res://Sprites/Creatures/BatAnimationsWalk1.png"
	elif creature == "Ladybug":
		r_var = "res://Sprites/Creatures/LadybugAnimationsWalk1.png"
	elif creature == "Lightsnake":
		r_var = "res://Sprites/Creatures/LightSnakeAnimationsWalk1.png"
	elif creature == "Rabbit":
		r_var = "res://Sprites/Creatures/RabbitWalk1.png"
	elif creature == "Rat":
		r_var = "res://Sprites/Creatures/Rat1.png"
	elif creature == "Snail":
		r_var = "res://Sprites/Creatures/SnailAnimationsWalk1.png"
	elif creature == "Wasp":
		r_var = "res://Sprites/Creatures/WaspAnimationsWalk1.png"
	elif creature == "Worm":
		r_var = "res://Sprites/Creatures/WormAnimationsWalk2.png"
	elif creature == "Capture Bot":
		r_var = "res://Sprites/Creatures/CaptureBot1AnimationsA1.png"
	elif creature == "Illumanati":
		r_var = "res://Sprites/Creatures/IllumanatiAnimationsWalk1.png"
	elif creature == "Octoalien":
		r_var = "res://Sprites/Creatures/OcctoAlienAnimationsWalk1.png"
	elif creature == "Dragonfly":
		r_var = "res://Sprites/Creatures/DragonflyAnimationsWalk1.png"
	elif creature == "Shell Crab":
		r_var = "res://Sprites/Creatures/ShellCrabAnimationsWalk1.png"
	elif creature == "Spore Core":
		r_var = "res://Sprites/Creatures/SporeCoreAnimationsWalk1.png"
	elif creature == "Tombstone":
		r_var = "res://Sprites/Creatures/TombstoneAnimationsWalk1.png"
	elif creature == "Fairy":
		r_var = "res://Sprites/Creatures/FairyAnimationsWalk1.png"
	elif creature == "Bat":
		r_var = "res://Sprites/Creatures/BatAnimationsWalk1.png"
	elif creature == "Bat":
		r_var = "res://Sprites/Creatures/BatAnimationsWalk1.png"
	elif creature == "Bat":
		r_var = "res://Sprites/Creatures/BatAnimationsWalk1.png"
	elif creature == "Bat":
		r_var = "res://Sprites/Creatures/BatAnimationsWalk1.png"
	elif creature == "Bat":
		r_var = "res://Sprites/Creatures/BatAnimationsWalk1.png"
	
	return r_var
