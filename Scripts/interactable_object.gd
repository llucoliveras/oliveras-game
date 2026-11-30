extends Area2D

@onready var exclamation_sign: Label = %ExclamationSign

var player_can_interact: bool = false
var appearing_transition_duration: float = 0.5
var _tween: Tween

func _ready() -> void:
	# Avoid duplicate connections if already connected in the editor Node tab
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	if not body_exited.is_connected(_on_body_exited):
		body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		_appearing_tween(true)
		exclamation_sign._start_vertical_pulse()
		player_can_interact = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		_appearing_tween(false)
		player_can_interact = false

func _appearing_tween(appearing: bool = true) -> void:
	if _tween and _tween.is_valid():
			_tween.kill()

	_tween = create_tween()
	_tween.set_trans(Tween.TRANS_SINE)
	_tween.set_ease(Tween.EASE_IN_OUT)
	
	if appearing:
		exclamation_sign.modulate = Color.TRANSPARENT
		_tween.tween_property(exclamation_sign, "modulate", Color.WHITE, appearing_transition_duration)
		exclamation_sign.visible = true
	else:
		exclamation_sign.modulate = Color.WHITE
		_tween.tween_property(exclamation_sign, "modulate", Color.TRANSPARENT, appearing_transition_duration/2)
		_tween.tween_callback(func() -> void: exclamation_sign.visible = false)
		
		
		
