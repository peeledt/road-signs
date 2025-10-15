extends Area2D

signal stop_requested

func _object_entered_sign(area: Area2D) -> void:
	if area.is_in_group('car'):
		stop_requested.emit()
