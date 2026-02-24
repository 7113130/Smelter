extends Resource
class_name Recipe

@export var Title: String 
@export var Icon: Texture2D
@export var Ingredients: Dictionary [Item, int]
@export var Product: Item
@export var ProductAmount: int = 1
@export var CookTime: float = 3.5
