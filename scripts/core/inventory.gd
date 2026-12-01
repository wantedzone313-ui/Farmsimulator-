extends Node

var money: int = 150
var items: Dictionary = {}

func add_item(item_name: String, amount: int = 1) -> void:
	items[item_name] = items.get(item_name, 0) + amount
	print("Added ", amount, "x ", item_name)

func has_item(item_name: String, amount: int = 1) -> bool:
	return items.get(item_name, 0) >= amount

func remove_item(item_name: String, amount: int = 1) -> bool:
	if not has_item(item_name, amount):
		return false
	items[item_name] -= amount
	if items[item_name] <= 0:
		items.erase(item_name)
	return true

func sell_all(prices: Dictionary) -> int:
	var total = 0
	for item_name in items.keys():
		var amount = items[item_name]
		var price = prices.get(item_name, 5)
		total += amount * price
	items.clear()
	money += total
	print("Sold for $", total, " | Money now: $", money)
	return total
