extends Node2D

var ball_scene: PackedScene = load("res://Scenes/ball.tscn")

func _on_ball_scored(side: Side) -> void:
	print(side)
	if side == Global.Side.PLAYER:
		Global.player_score += 1
	elif side == Global.Side.OPPONENT:
		Global.opponent_score += 1
	get_tree().call_group("UI", "update_score")
	
	await get_tree().create_timer(1.5).timeout
	var ball = ball_scene.instantiate()
	add_child(ball);
	ball.connect("scored", _on_ball_scored)
	pass # Replace with function body.
