extends Node2D

var stored_ref = null

func get_top_bot_text():
	if stored_ref.inter_type == "shop_item":
		get_node("TopLabel").text = stored_ref.for_sale
		get_node("BotLabel").text = str(stored_ref.base_price + stored_ref.get_parent().get_node(stored_ref.linked_shop).changed_prices[get_parent().get_parent().player_number]) + " Sells"
	else:
		get_node("TopLabel").text = stored_ref.top_label
		get_node("BotLabel").text = stored_ref.bot_label
