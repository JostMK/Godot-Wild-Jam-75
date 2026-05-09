@tool
extends Node2D
class_name AudioSourceVisualizerComponent

@export var target: AudioStreamPlayer2D

func _ready() -> void:
	if get_parent() is AudioStreamPlayer2D:
		target = get_parent()


func _process(_delta: float) -> void:
	# it would be better to only call this if any relevant value changed
	# but since this is only for debugging purposes, keeping it simple is preferred over performance
	queue_redraw()
	

func _draw() -> void:
	if not target:
		return
	
	# calculate difference in global positions since gizmos get drawn relative to own global position
	var local_offset: Vector2 = target.global_position - global_position
	
	draw_circle(local_offset, target.max_distance, Color.RED, false)
	
	# https://github.com/godotengine/godot/blob/0f95e9f8e665cedaa5aace5f6f86de2b4b5a8c60/scene/2d/audio_stream_player_2d.cpp#L160C9-L160C20
	# solving formula for distance with multiplier set to 0.5
	var half_volume_distance: float = target.max_distance * (1 - pow(0.5, 1.0 / target.attenuation))
	draw_circle(local_offset, half_volume_distance, Color.ORANGE, false)
