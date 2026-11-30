extends Node


func _physics_process(delta):
	if get_parent().locked == false:
		if get_parent().control_scheme == "keyboard":
			
			if Input.is_action_just_pressed("keyboard_inter_a"):
				get_parent().get_node("PlayerMI").inter_button_pressed("A",true)
			elif Input.is_action_just_pressed("keyboard_inter_b"):
				get_parent().get_node("PlayerMI").inter_button_pressed("B",true)
			elif Input.is_action_just_pressed("keyboard_inter_x"):
				get_parent().get_node("PlayerMI").inter_button_pressed("X",true)
			elif Input.is_action_just_pressed("keyboard_inter_y"):
				get_parent().get_node("PlayerMI").inter_button_pressed("Y",true)
			
			if Input.is_action_just_pressed("keyboard_jump", false):
				get_parent().get_node("FGTimers/FloorJumpTimer").start(0.1)
				get_parent().wants_to_jump = true
	#		if event.is_action("keyboard_jump"):
	#			if get_parent().can_slow_fall:
	#				get_parent().is_slow_falling = true
			if Input.is_action_just_released("keyboard_jump", false):
				get_parent().half_jump()
				get_parent().is_slow_falling = false
			if Input.is_action_just_pressed("keyboard_checkpoint", false):
				get_parent().get_node("PlayerMI").back_to_checkpoint()
			
			
			if Input.is_action_pressed("keyboard_right", true) && Input.is_action_pressed("keyboard_left", true):
				get_parent().player_direction = 0
			elif Input.is_action_pressed("keyboard_right", false):#echo off here might be bad?
				get_parent().player_direction = 1
			elif Input.is_action_pressed("keyboard_left", false):
				get_parent().player_direction = -1
			else:
				get_parent().player_direction = 0
		
		
		elif get_parent().control_scheme == "controller0":
			
			if Input.is_action_just_pressed("controller0_inter_a"):
				get_parent().get_node("PlayerMI").inter_button_pressed("A",true)
			elif Input.is_action_just_pressed("controller0_inter_b"):
				get_parent().get_node("PlayerMI").inter_button_pressed("B",true)
			elif Input.is_action_just_pressed("controller0_inter_x"):
				get_parent().get_node("PlayerMI").inter_button_pressed("X",true)
			elif Input.is_action_just_pressed("controller0_inter_y"):
				get_parent().get_node("PlayerMI").inter_button_pressed("Y",true)
			
			if Input.is_action_just_pressed("controller0_jump", false):
				get_parent().get_node("FGTimers/FloorJumpTimer").start(0.1)
				get_parent().wants_to_jump = true
	#		if event.is_action("keyboard_jump"):
	#			if get_parent().can_slow_fall:
	#				get_parent().is_slow_falling = true
			if Input.is_action_just_released("controller0_jump", false):
				get_parent().half_jump()
				get_parent().is_slow_falling = false
			if Input.is_action_just_pressed("controller0_checkpoint", false):
				get_parent().back_to_checkpoint()
			
			
			if Input.is_action_pressed("controller0_right", true) && Input.is_action_pressed("controller0_left", true):
				get_parent().player_direction = 0
			elif Input.is_action_pressed("controller0_right", false):#echo off here might be bad?
				get_parent().player_direction = 1
			elif Input.is_action_pressed("controller0_left", false):
				get_parent().player_direction = -1
			else:
				get_parent().player_direction = 0
	#		if Input.is_action_pressed("keyboard_interact", false):
	#			get_parent().is_interacting[0] = true
	#		else:
	#			get_parent().is_interacting[0] = false
	#			get_parent().is_interacting[1] = 0
