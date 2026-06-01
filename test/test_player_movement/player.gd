extends Node2D

@onready var line: Line2D = $Line2D

@onready var STEP_SIZE = line.width * 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	line.clear_points()
	line.add_point(Vector2.ZERO)

func _unhandled_input(event: InputEvent) -> void:
	# super basic 4 directional movement
	var target = Vector2.ZERO
	if event.is_action_pressed("up"):
		target = Vector2.UP
	elif event.is_action_pressed("down"):
		target = Vector2.DOWN
	elif event.is_action_pressed("left"):
		target = Vector2.LEFT
	elif event.is_action_pressed("right"):
		target = Vector2.RIGHT
	
	if target == Vector2.ZERO:
		return
	
	# figure out where the new point will be
	var last_point = line.points[-1]
	var new_point = last_point + target * STEP_SIZE
	
	# no need to worry about colliding with 0 or 1 point
	if line.get_point_count() < 2:
		line.add_point(new_point)
	else:
		# when trying to move back where we came from, just remove the last point
		var last_point_2 = line.points[-2]
		if new_point == last_point_2:
			line.remove_point(line.get_point_count() - 1)
		
		# make sure we won't collide with the rest of the body
		# TODO physics body instead! the line should only be a visual representation.
		elif !line.points.has(new_point):
			line.add_point(new_point)
		
		get_viewport().set_input_as_handled()
