extends Area2D

@onready var stop_zone = %StopSign
var can_move = true

func _ready() -> void:
	stop_zone.stop_requested.connect(ossr)
	global_position = get_viewport_rect().size / 2

func _physics_process(delta: float) -> void:
	if can_move: global_position.x += 10

func ossr():
	can_move = false
