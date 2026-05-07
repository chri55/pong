extends CharacterBody2D


const SPEED = 300.0
var XPOS = 1245;



func _physics_process(delta: float) -> void:
	velocity = Vector2(0, Global.ball_direction_y) * SPEED
	move_and_slide()
	position.x = XPOS
	pass


func _on_opp_ball_detector_mid_body_entered(body: Node2D) -> void:
	print(body)

	if body.is_in_group("Ball"):
		get_tree().call_group("Ball", "change_direction", Global.Direction.X)
	pass # Replace with function body.


func _on_opp_ball_detector_top_body_entered(body: Node2D) -> void:
	print(body)

	if body.is_in_group("Ball"):
		get_tree().call_group("Ball", "change_direction", Global.Direction.Y)
	pass # Replace with function body.


func _on_opp_ball_detector_bottom_body_entered(body: Node2D) -> void:
	print(body)

	if body.is_in_group("Ball"):
		get_tree().call_group("Ball", "change_direction", Global.Direction.Y)
	pass # Replace with function body.
