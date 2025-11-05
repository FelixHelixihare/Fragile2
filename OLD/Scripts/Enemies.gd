extends Node2D

signal waveCleared
var active = false
var bashed = false

func _process(_delta):
	if get_child_count() == 0 && active:
		active = false
		emit_signal("waveCleared")
