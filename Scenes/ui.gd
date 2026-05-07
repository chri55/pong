extends CanvasLayer


func _ready():
	update_score()
	
func update_score():
	$MarginContainer/HBoxContainer/ScoreLabel.text = str(Global.player_score) + ' | ' + str(Global.opponent_score) 
