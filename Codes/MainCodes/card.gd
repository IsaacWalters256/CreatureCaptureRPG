extends Node2D

var active = false
var in_ani = false

func start(card_info,backing):
	var deck_spawning_tween = get_tree().create_tween()
	deck_spawning_tween.tween_property(self,"position",Vector2(0,0),1)
	
	get_node("FadeAway/Backing").add_child(backing.instantiate())
	
	get_node("MonsterSprite").texture = load(card_info.art_sheet)
	get_node("MonsterSprite").frame = card_info.frame
	
	get_node("FadeAway/Text").text = card_info.text
	
	get_node("FadeAway/Border").frame = card_info.color
	
	get_node("Power").text = str(card_info.power)
	
	flip_card(false,false)

func flip_card(play_ani,to_front,second=false):
	if play_ani:
		if second == false:
			var flip_tween = get_tree().create_tween()
			flip_tween.tween_property(self,"position",Vector2(self.position.x,self.position.y-4),0.2)
			flip_tween.parallel().tween_property(self,"scale",Vector2(0,1),0.2)
			flip_tween.parallel().tween_callback(self.flip_card_helper.bind(to_front))
			flip_tween.tween_callback(self.flip_card.bind(true,to_front,true))
		else:
			var flip_tween = get_tree().create_tween()
			flip_tween.tween_property(self,"position",Vector2(self.position.x,self.position.y+4),0.2)
			flip_tween.parallel().tween_property(self,"scale",Vector2(1,1),0.2)
	else:
		flip_card_helper(to_front)
func flip_card_helper(to_front):
	get_node("FadeAway/Backing").get_children()[0].get_node("Div").visible = to_front
	get_node("Power").visible = to_front
	get_node("FadeAway/Text").visible = to_front
	get_node("FadeAway/Cost").visible = to_front
	get_node("FadeAway/Gives").visible = to_front
	get_node("FadeAway/Name").visible = to_front
	get_node("FadeAway/Border").visible = to_front
	get_node("MonsterSprite").visible = to_front
	get_node("PowerOutline").visible = to_front

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
