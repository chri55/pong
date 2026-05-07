extends CharacterBody2D

signal scored(side: Side)

enum Direction {X, Y}

const SPEED = 300
var angle: float = 1.0

func get_new_angle(start: float = 0.9, end: float = 3.0) -> float:
	var rng = RandomNumberGenerator.new()
	return rng.randf_range(start, end)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = get_viewport_rect().size[0] / 2 - ($BallColliderShape.shape.get_rect().size[0])
	position.y = get_viewport_rect().size[1] / 2 - ($BallColliderShape.shape.get_rect().size[0])
	var directions = [1, -1]
	Global.ball_direction_x = directions.pick_random()
	Global.ball_direction_y = directions.pick_random()
	angle = get_new_angle()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var visible_rect = get_viewport().get_visible_rect().size
	var mvmt = Vector2(Global.ball_direction_x, Global.ball_direction_y * angle)
	velocity = mvmt.normalized() * SPEED
	var collision = move_and_collide(velocity * delta)
	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("Goal"):
			Global.ball_direction_y = 0
			if collider.is_in_group("PlayerScore"):
				scored.emit(Global.Side.PLAYER)
			elif collider.is_in_group("OpponentScore"):
				scored.emit(Global.Side.OPPONENT)
			queue_free()
		if (collider.is_in_group("ChangeDirectionY")):
			angle = get_new_angle()
			change_direction(Direction.Y)
			pass
	pass
	
func change_direction(direction: Direction):
	print(direction)
	if direction == Direction.X:
		Global.ball_direction_x = -Global.ball_direction_x
	if direction == Direction.Y:
		Global.ball_direction_y = -Global.ball_direction_y
