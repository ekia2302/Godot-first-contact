class_name Switch extends Area2D
signal open

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var switch_sound: AudioStreamPlayer2D = $SwitchSound
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


func _on_body_entered(body):
	switch_sound.play()
	collision_shape_2d.queue_free()
	animated_sprite_2d.play("switched")
	open.emit()
