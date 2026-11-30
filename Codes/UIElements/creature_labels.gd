extends Node2D

var shadow = null

func _ready():
	pass # Replace with function body.

func follow_creature(creature_ref):
	shadow = creature_ref
	get_node("PanelContainer/VBoxContainer/TypeLabel").text = shadow.creature_type
	get_node("PanelContainer/VBoxContainer/NameLabel").text = shadow.unique_name

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if shadow:
		self.position.x = shadow.position.x
		self.position.y = shadow.position.y + 10
		self.visible = shadow.visible
		get_node("PanelContainer/VBoxContainer/HPLabel").text = str(shadow.hp[0]) + "/" + str(shadow.hp[1])
		get_node("PanelContainer/VBoxContainer/BaseStats/AttackLabel").text = str(shadow.attack[0])
		get_node("PanelContainer/VBoxContainer/BaseStats/DefenceLabel").text = str(shadow.defence[0])
		get_node("PanelContainer/VBoxContainer/DamageStats/BleedLabel").text = str(shadow.bleed[0])
		get_node("PanelContainer/VBoxContainer/DamageStats/PoisonLabel").text = str(shadow.poison[0])
		get_node("PanelContainer/VBoxContainer/TurnStats/FireLabel").text = str(shadow.fire[0])
		#get_node("PanelContainer/VBoxContainer/TurnStats/CurseLabel").text = str(shadow.poison[0]
