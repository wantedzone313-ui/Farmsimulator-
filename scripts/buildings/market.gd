extends Area3D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player_vehicle"):
		var earned = Inventory.sell_all(GameManager.crop_prices)
		print("Market sold! +$", earned)
