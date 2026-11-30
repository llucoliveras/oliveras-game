extends Label

@export var vertical_scale_max: float = 1.1
@export var vertical_scale_min: float = 0.9
@export var half_cycle_duration: float = 0.6

var _tween: Tween

func _ready() -> void:
	resized.connect(_update_pivot)
	_update_pivot()
	_start_vertical_pulse()

func _update_pivot() -> void:
	# Anchor bottom edge (size.y) so scale:y grows upward; center X
	pivot_offset = Vector2(size.x * 0.5, size.y)

func _start_vertical_pulse() -> void:
	if _tween and _tween.is_valid():
		_tween.kill()

	_update_pivot()
	scale = Vector2(1.0, 1.0)
	_tween = create_tween()
	_tween.set_loops()
	_tween.set_trans(Tween.TRANS_SINE)
	_tween.set_ease(Tween.EASE_IN_OUT)

	_tween.tween_property(self, "scale:y", vertical_scale_max, half_cycle_duration)
	_tween.tween_property(self, "scale:y", vertical_scale_min, half_cycle_duration)
	#_tween.tween_property(self, "scale:y", 1.0, half_cycle_duration * 0.5)
