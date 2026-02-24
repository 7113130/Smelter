extends Character

@export var inventory: Inventory
@export var test_hint_item: InventoryItem
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	move_and_slide()

func _on_area_2d_body_entered(body):
	if body in get_tree().get_nodes_in_group("Items"):
		self.inventory.add_item(body as Item, 1)
	print(body)
func _on_area_2d_area_entered(area):
	if area in get_tree().get_nodes_in_group("Items"):
		self.inventory.add_item(area as Item, 1)
	print(area)

func Player():
	pass
