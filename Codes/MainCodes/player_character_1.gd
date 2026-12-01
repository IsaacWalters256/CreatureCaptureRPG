extends CharacterBody2D

var what_is = "player"
@export var player_number = 0
@export var control_scheme = "keyboard"
var p_class = "Ranger"

const UP = Vector2(0,-1)
var gravity = 1150
var under_water_gravity = 100
var speed = 15000
var current_speed = 0
var jump_height = -555#-450
var motion = Vector2()
var apply_x_force = 0
var direction = 0
var player_direction = 0
var momentum_builder = 0
var wants_to_jump = false
var is_floating_on_ground = true
#var current_collision_array = [false,false]
var is_under_water = false
var can_wall_jump = true
var wall_jump_status = 0
var chain_wall_jump = true
#var can_slow_fall = false
var is_slow_falling = false #no touch
var locked = false
#var in_battle_ui = false
var can_double_jump = true
var double_jump_status = 0

var current_ani = "idle"
var current_env_area = null

var movement_train = []
#var passive_facing = 0
var passive_facing = true

func _ready():
	pass

func half_jump():
	if motion.y < 0:
		motion.y = motion.y * 0.6

func _physics_process(delta):
	#if is_interacting[0] == true: #change this all to just ref the main node
	#	interactable_activate()
	
	#this is what is checking to see if we are on the floor
	#prob seperate this so that wall jumping is a one and done
	if is_on_floor() == true:
		is_floating_on_ground = true
		wall_jump_status = 0
		get_node("FGTimers/FloatingGroundTimer").start()
		if can_double_jump == true:
			double_jump_status = 0
	
	if wants_to_jump == true:
		if is_on_floor() == false && (can_wall_jump == true && (wall_jump_status == 0 || (wall_jump_status == 2 && chain_wall_jump == true)) && get_node("WallJumps/Left").is_colliding()):
			#print("wall_left")
			motion.y = jump_height
			wants_to_jump = false
			is_floating_on_ground = false
			if current_speed < 0:
				current_speed = current_speed * -1
			current_speed = current_speed + 500
			wall_jump_status = 1
			#apply_x_force = 15050
			#get_node("MainTimer/RemoveXForceTimer").start(0.4)
		elif is_on_floor() == false && (can_wall_jump == true && (wall_jump_status == 0 || (wall_jump_status == 1 && chain_wall_jump == true)) && get_node("WallJumps/Right").is_colliding()):
			#print("wall_right")
			motion.y = jump_height
			wants_to_jump = false
			is_floating_on_ground = false
			if current_speed > 0:
				current_speed = current_speed * -1
			current_speed = current_speed - 500
			wall_jump_status = 2
			#apply_x_force = -15050
			#get_node("MainTimer/RemoveXForceTimer").start(0.4)
		elif is_floating_on_ground == true:#jumping off a floor
			#print("normal_jump")
			motion.y = jump_height
			wants_to_jump = false
			is_floating_on_ground = false
		elif is_under_water == true:
			#print("under_water")
			motion.y = jump_height #* under water jump height?
			wants_to_jump = false
			is_floating_on_ground = false
		elif can_double_jump == true && double_jump_status == 0:
			#print("double_jump")
			motion.y = jump_height
			wants_to_jump = false
			is_floating_on_ground = false
			double_jump_status = 1
			wall_jump_status = 0
		#else:
		#	wants_to_jump = false
	#wants to jump is set true by the controls node
#	if wants_to_jump == true && (is_floating_on_ground == true || is_under_water == true):
#		motion.y = jump_height
#		wants_to_jump = false
#		is_floating_on_ground = false
#		#change this from can_wall_jump to is_wall_jumping?
#		if (can_wall_jump == true && (get_node("WallJumps/Left").is_colliding())):
#			apply_x_force = -15050
#			get_node("MainTimer/RemoveXForceTimer").start(0.3)
#		elif (can_wall_jump == true && (get_node("WallJumps/Right").is_colliding())):
#			apply_x_force = 15050
#			get_node("MainTimer/RemoveXForceTimer").start(0.3)
	
	#makes you slower if you are on a wall?
	if can_wall_jump == true && (get_node("WallJumps/Left").is_colliding() || get_node("WallJumps/Right").is_colliding()) && is_on_floor() == false:
		if motion.y < 0:
			if is_under_water == false:
				motion.y += gravity * delta
			else:
				motion.y += under_water_gravity * delta
		else:
			motion.y = 5000 * delta
	elif is_on_floor() == false:
		if is_under_water == false:
			motion.y += gravity * delta
		else:
			motion.y += under_water_gravity * delta
	
	#no clue what this does rn
	#if is_slow_falling == true && motion.y > -25:
	#	motion.y = 7000 * delta
	
	if movement_train.size() > 0:
		if movement_train[0] > self.get_global_position().x - 20 && movement_train[0] < self.get_global_position().x + 20:
			movement_train.pop_front()
			player_direction = 0
			current_speed = 0
		elif movement_train[0] > self.get_global_position().x:
			player_direction = 1
		elif movement_train[0] < self.get_global_position().x:
			player_direction = -1
	
	var speed_reducer = 75
	if is_on_floor() == true:
		speed_reducer = 350
	if player_direction != 0:
		speed_reducer = speed_reducer/2
	if current_speed < 0:
		current_speed = current_speed + speed_reducer
	elif current_speed > 0:
		current_speed = current_speed - speed_reducer
	if current_speed > -20 && current_speed < 20:
		current_speed = 0
	
	#moving left and right slow to fast over time?
	if player_direction == -1 || player_direction == 1:
		if momentum_builder < 5:
			momentum_builder = momentum_builder + 1
		#if current_speed < 250:
		#	current_speed = 250
		if current_speed < speed && current_speed > -speed:
			if (player_direction == -1 && !get_node("WallJumps/Left").is_colliding()) || (player_direction == 1 && !get_node("WallJumps/Right").is_colliding()):
				current_speed = current_speed + ((150 + momentum_builder * 50)  * player_direction)
	else:
		if momentum_builder > 0:
			momentum_builder = momentum_builder - 1
			if momentum_builder < 0:
				momentum_builder = 0
	
#	if get_node("WallJumps/Left").is_colliding() && current_speed < -21:# && player_direction == -1:
#		current_speed = 0
#	elif get_node("WallJumps/Right").is_colliding() && current_speed > 21:# && player_direction == 1:
#		current_speed = 0
	
	
	
	motion.x = (current_speed + apply_x_force) * delta
	if motion.x > -20 && motion.x < 20:
		motion.x = 0
	
	
	#check if wall sliding (colliding with a wall)
	#jump off of a wall vs the floor vs double jump
	#if on ground
	#check if motion is above an amount, play animation
	#check what direction is being pressed by the player
	if is_on_floor():
		if !get_node("WallJumps/Left").is_colliding() && !get_node("WallJumps/Right").is_colliding():
			if motion.x > 0:
				get_node("Sprites/AnimatedSprite2D").play(p_class + "_sprint")
				get_node("Sprites/AnimatedSprite2D").flip_h = false
			elif motion.x < 0:
				get_node("Sprites/AnimatedSprite2D").play(p_class + "_sprint")
				get_node("Sprites/AnimatedSprite2D").flip_h = true
			else:
				get_node("Sprites/AnimatedSprite2D").play(p_class + "_default")
				if locked == true:
					if passive_facing == false:
						get_node("Sprites/AnimatedSprite2D").flip_h = true
					else:
						get_node("Sprites/AnimatedSprite2D").flip_h = false
		else:
			get_node("Sprites/AnimatedSprite2D").play(p_class + "_default")
	else:
		if get_node("WallJumps/Left").is_colliding():
			get_node("Sprites/AnimatedSprite2D").play(p_class + "_wallslide")
			get_node("Sprites/AnimatedSprite2D").flip_h = false
		elif get_node("WallJumps/Right").is_colliding():
			get_node("Sprites/AnimatedSprite2D").play(p_class + "_wallslide")
			get_node("Sprites/AnimatedSprite2D").flip_h = true
		else:
			if motion.x > 0:
				get_node("Sprites/AnimatedSprite2D").flip_h = false
			elif motion.x < 0:
				get_node("Sprites/AnimatedSprite2D").flip_h = true
			if motion.y < 0:
				get_node("Sprites/AnimatedSprite2D").play(p_class + "_jump")
			elif motion.y >= 0:
				get_node("Sprites/AnimatedSprite2D").play(p_class + "_fall")
			
	
	get_node("Label").text = current_ani
	#the actuall move functions :)
	set_velocity(motion)
	set_up_direction(UP)
	move_and_slide()
	motion = velocity
#end of physics process


func _on_floor_jump_timer_timeout():
	wants_to_jump = false

func _on_floating_ground_timer_timeout():
	is_floating_on_ground = false

func _on_remove_x_force_timer_timeout():
	apply_x_force = 0


func _on_self_area_area_entered(area):
	get_node("PlayerMI").area_triggered(area, true)

func _on_self_area_area_exited(area):
	get_node("PlayerMI").area_triggered(area, false)
