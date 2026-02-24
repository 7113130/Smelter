extends Area2D

var CanUI = false
var Fuel = false
var PlayerClose = false
var Ingot = preload("res://Inventory/InventorySlot/InventoryItem/Items/CopperIngot.tscn")
@onready var UI = $UI
#Hides UI and stops timer until needed
func _ready():
	UI.hide()
	$BurnTime.stop()

func _physics_process(_delta: float) -> void:
#Checking if Fuel is present to change annimations
	if Fuel == false:
		$Fire.play("UnLit")
	if Fuel == true:
		$Fire.play("Lit")
#Check if player is close and to provide fuel
#change later to another source
	if PlayerClose:
		if Input.is_action_just_pressed("ui_accept"):
			Fuel = true
			$BurnTime.start()
	#print(Fuel)
#Turning stuff on if player is close enough
func _on_body_entered(body: Node2D) -> void:
	if "Player" in body.name:
		PlayerClose = true
		CanUI = true
		UI.show()

#Turning stuff off If player left
func _on_body_exited(body: Node2D) -> void:
	if "Player" in body.name:
		PlayerClose = false
		CanUI = false
		UI.hide()

#put out fire after delay
func _on_burn_time_timeout() -> void:
	if Fuel == true:
		Fuel = false
	DropIngot()

#Drop an instance of Ingot
func DropIngot():
	var IngotInstance = Ingot.instantiate()
	IngotInstance.global_position = $SpawnPoint.global_position
	get_parent().add_child(IngotInstance)
