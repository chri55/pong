extends CharacterBody2D


@export var SPEED = 300.0
var XPOS = 40;

func _ready() -> void:
	position = Vector2(XPOS, 260)

func _physics_process(delta: float) -> void:
	var yMvmt = Input.get_axis( "Up", "Down")
	var mvmt = Vector2(0, yMvmt)
	velocity = mvmt * SPEED
	move_and_slide()
	position.x = XPOS


func _on_player_ball_detector_mid_body_entered(body: Node2D) -> void:
	print(body)
	if body.is_in_group("Ball"):
		get_tree().call_group("Ball", "change_direction", Global.Direction.X)
	pass # Replace with function body.


func _on_player_ball_detector_top_body_entered(body: Node2D) -> void:
	print(body)

	if body.is_in_group("Ball"):
		get_tree().call_group("Ball", "change_direction", Global.Direction.Y)
	pass # Replace with function body.


func _on_player_ball_detector_bottom_body_entered(body: Node2D) -> void:
	print(body)

	if body.is_in_group("Ball"):
		get_tree().call_group("Ball", "change_direction", Global.Direction.Y)
	pass # Replace with function body.
