extends Node


func _physics_process(delta):
	#if get_parent().mode != "none":
	if get_parent().linked_player.get_parent().control_scheme == "keyboard":
		
		if Input.is_action_just_pressed("keyboard_inter_a"):
			get_parent().ui_button_pressed("A")
		elif Input.is_action_just_pressed("keyboard_inter_b"):
			get_parent().ui_button_pressed("B")
		elif Input.is_action_just_pressed("keyboard_inter_x"):
			get_parent().ui_button_pressed("X")
		elif Input.is_action_just_pressed("keyboard_inter_y"):
			get_parent().ui_button_pressed("Y")
		
		if Input.is_action_just_pressed("keyboard_jump", false):
			get_parent().ui_button_pressed("LT")
		
		if Input.is_action_just_pressed("keyboard_right", true):#echo off here might be bad?
			get_parent().ui_button_pressed("Right")
		elif Input.is_action_just_pressed("keyboard_left", true):
			get_parent().ui_button_pressed("Left")
		elif Input.is_action_just_pressed("keyboard_up", true):
			get_parent().ui_button_pressed("Up")
		elif Input.is_action_just_pressed("keyboard_down", true):
			get_parent().ui_button_pressed("Down")
		
		elif Input.is_action_just_pressed("keyboard_select", true):
			get_parent().ui_button_pressed("Select")
	
	
	elif get_parent().linked_player.get_parent().control_scheme == "controller0":
		if Input.is_action_just_pressed("controller0_inter_a"):
			get_parent().ui_button_pressed("A")
		elif Input.is_action_just_pressed("controller0_inter_b"):
			get_parent().ui_button_pressed("B")
		elif Input.is_action_just_pressed("controller0_inter_x"):
			get_parent().ui_button_pressed("X")
		elif Input.is_action_just_pressed("controller0_inter_y"):
			get_parent().ui_button_pressed("Y")
		
		if Input.is_action_just_pressed("controller0_jump", false):
			get_parent().ui_button_pressed("LT")
		
		if Input.is_action_just_pressed("controller0_right", true):#echo off here might be bad?
			get_parent().ui_button_pressed("Right")
		elif Input.is_action_just_pressed("controller0_left", true):
			get_parent().ui_button_pressed("Left")
		elif Input.is_action_just_pressed("controller0_up", true):
			get_parent().ui_button_pressed("Up")
		elif Input.is_action_just_pressed("controller0_down", true):
			get_parent().ui_button_pressed("Down")
		
		elif Input.is_action_just_pressed("controller0_select", true):
			get_parent().ui_button_pressed("Select")
