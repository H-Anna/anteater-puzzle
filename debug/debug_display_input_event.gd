extends Label

#TODO god damn it
#@export_custom(PROPERTY_HINT_INPUT_NAME, "", PROPERTY_USAGE_ARRAY & PROPERTY_USAGE_DEFAULT) var actions: Array[StringName]

@export var actions: Array[StringName]
@export var visible_duration: float = 2.0
@export var fade_duration: float = 2.0

var tween: Tween

func _input(event: InputEvent) -> void:
	for action in actions:
		if event.is_action_pressed(action):
			text = action
			fade_tween()

func reset() -> void:
	self_modulate.a = 1.0

func fade_tween() -> void:
	if tween != null:
		tween.kill()
	
	tween = self.create_tween()
	tween.tween_callback(reset)
	tween.tween_property(self, "self_modulate:a", 0.0, fade_duration).set_delay(visible_duration)
