extends StaticBody2D

@export var switch: Switch
 
func _ready():
	switch.open.connect(_on_open)
	
func _on_open():
	queue_free()
