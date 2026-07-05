extends Node2D

@onready var player := $Player
@onready var canvas_layer := $CanvasLayer

var game_over := preload("uid://b5j734m5ynmrw")

func _on_button_pressed():
	player.jump()

func _on_player_died():
	canvas_layer.add_child(game_over.instantiate())
