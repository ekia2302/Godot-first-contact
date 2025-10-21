extends Area2D
signal ended
@export var transition = false
@export var transition_path = "res://Level/level_1.tscn"
@onready var end_sound: AudioStreamPlayer2D = $EndSound
@onready var end = preload("res://object_scences/win_screen.tscn")

func _on_body_entered(body):
	end_sound.play()
	if transition:
		get_tree().change_scene_to_file(transition_path)
	else:
		add_child(end.instantiate())
		ended.emit()
