extends Node2D

var what_is = "interactable" #16
var is_active = true
@export var tiles_wide = 1

var top_label = ""
var bot_label = ""

var inter_type = "shop_item"
@export var for_sale = ""
@export var base_price = 10
@export var linked_shop = ""
@export var quantity = 1
@export var quality = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	get_node("Area2D/CollisionShape2D").shape.size.x = tiles_wide * 16

func inter_acta(player_ref, player_number):
	if player_ref.buynsells >= base_price + get_parent().get_node(linked_shop).changed_prices[player_number]:
		player_ref.buynsells = player_ref.buynsells - base_price + get_parent().get_node(linked_shop).changed_prices[player_number]
		player_ref.linked_ui.update_money(player_ref.buynsells)
		quantity = quantity - 1
		if get_node("CreatureDictionary").cd.has(for_sale):
			if player_ref.creatures.size() < 3:
				var creature_inst = load("res://Codes/Creatures/creature.tscn").instantiate()
				#get_parent().get_parent().add_child(creature_inst)
				creature_inst.init_creature(for_sale,quality,get_parent().get_parent().get_parent())
				creature_inst.pc_owner = player_ref
				player_ref.add_new_creature(creature_inst)
		#add the thing to the player inventory
		if quantity == 0:
			is_active = false
			get_node("Area2D/CollisionShape2D").disabled = true
			get_node("BaseSprite").visible = false
		#get_parent().get_node(linked_shop).item_purchased()
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
