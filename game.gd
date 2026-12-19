extends Node2D

var coin_scene: PackedScene = preload("res://coin.tscn")
var score: int = 0

func _on_coin_timer_timeout() -> void:
	var new_coin := coin_scene.instantiate() as Area2D
	new_coin.position = Vector2(randf_range(16.0, 1136.0), -20)
	new_coin.collected.connect(_on_coin_collected)
	add_child(new_coin)
	
func _on_coin_collected() -> void:
	score += 1
	print("Score: ", score)
