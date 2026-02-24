extends CharacterBody2D
class_name Character

@onready var Walk_Speed = 300
@onready var Animate = $AnimatedSprite2D

func _process (_delta):
	pass

func _physics_process(delta):
	var Screen_Size = get_viewport_rect().size
	var velocity = Vector2(0,0)
	if Input.is_action_pressed("ui_right"):
		velocity.x = Walk_Speed
		Animate.play("Walk_Right")
	if Input.is_action_just_released("ui_right"):
		Animate.play("Idle_Right")
	if Input.is_action_pressed("ui_left"):
		velocity.x = -Walk_Speed
		Animate.play("Walk_Left")
	if Input.is_action_just_released("ui_left"):
		Animate.play("Idle_Left")
	if Input.is_action_pressed("ui_up"):
		velocity.y = -Walk_Speed
		Animate.play("Walk_Up")
	if Input.is_action_just_released("ui_up"):
		Animate.play("Idle_Up")
	if Input.is_action_pressed("ui_down"):
		velocity.y = Walk_Speed
		Animate.play("Walk_Down")
	if Input.is_action_just_released("ui_down"):
		Animate.play("Idle_Down")
	if velocity.length() > 0:
		velocity = velocity.normalized() * Walk_Speed
		
	position += velocity * delta
	global_position = global_position.clamp(Vector2(0,0), Screen_Size)
	
