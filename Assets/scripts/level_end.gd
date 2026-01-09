extends Area2D
signal ended
@export var uebergang = false
@export var uebergang_pfad = "res://Level/level_1.tscn"
@onready var end_sound: AudioStreamPlayer2D = $EndSound
@onready var end = preload("res://node_parts/siegfenster.tscn")

func _on_body_entered(body):
	end_sound.play()
	if uebergang:
		get_tree().change_scene_to_file(uebergang_pfad)
	else:
		add_child(end.instantiate())
		ended.emit()
