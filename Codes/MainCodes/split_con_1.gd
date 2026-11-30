extends SubViewportContainer

var a_character = 0
var pc_ref = null
var cam_offset = [0,0]
var mode = "follow_pc"
@onready var cam_ref = get_node("SubViewport/Camera2D")

#battle mode
var cam_speed = 1
var cam_delta_speed = 100
var cam_target_pos = [1,1]
var cam_zoom = 1
var cam_zoom_speed = 1
var shake_offset = 1

func _physics_process(delta):
	
	if pc_ref:
		if mode == "follow_pc":
			cam_ref.position.x = pc_ref.get_global_position().x + cam_offset[0]
			cam_ref.position.y = pc_ref.get_global_position().y + cam_offset[1]
			cam_ref.zoom.x = cam_zoom
			cam_ref.zoom.y = cam_zoom
			
		elif mode == "battle":
			if cam_ref.position.x < cam_target_pos[0] - shake_offset + (cam_offset[0]/cam_zoom):
				cam_ref.position.x = cam_ref.position.x + (cam_speed * delta * cam_delta_speed)
			elif cam_ref.position.x > cam_target_pos[0] + shake_offset + (cam_offset[0]/cam_zoom):
				cam_ref.position.x = cam_ref.position.x - (cam_speed * delta * cam_delta_speed)
			if cam_ref.position.y < cam_target_pos[1] - shake_offset + (cam_offset[1]/cam_zoom):
				cam_ref.position.y = cam_ref.position.y + (cam_speed * delta * cam_delta_speed)
			elif cam_ref.position.y > cam_target_pos[1] + shake_offset + (cam_offset[1]/cam_zoom):
				cam_ref.position.y = cam_ref.position.y - (cam_speed * delta * cam_delta_speed)
			
			if cam_ref.zoom.x < cam_zoom - (cam_zoom_speed * 0.01):
				cam_ref.zoom.x = cam_ref.zoom.x + (cam_zoom_speed * 0.01)
				cam_ref.zoom.y = cam_ref.zoom.x
			elif cam_ref.zoom.x > cam_zoom + (cam_zoom_speed * 0.01):
				cam_ref.zoom.x = cam_ref.zoom.x - (cam_zoom_speed * 0.01)
				cam_ref.zoom.y = cam_ref.zoom.x
