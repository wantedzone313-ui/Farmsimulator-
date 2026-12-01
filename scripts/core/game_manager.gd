extends Node

var crop_prices = {
	"Wheat": 8,
	"Corn": 12,
	"Tomato": 15
}

func get_price(crop_name: String) -> int:
	return crop_prices.get(crop_name, 5)
