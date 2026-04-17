extends CharacterBody2D

var markers:Array[Marker2D]

func _ready() -> void:
	for mark in get_node("Markers").get_children():
		
		markers.append(mark as Marker2D)
	
	print(markers)
	
	for mark2:Marker2D in markers:
		var o:Tween = mark2.create_tween()
		o.set_loops(0)
		o.set_ease(Tween.EASE_IN_OUT)
		o.set_trans(Tween.TRANS_SINE)
		o.tween_property(
			mark2,"position",
			mark2.position + Vector2(0,200),1.5
		)
		o.tween_property(
			mark2,"position",
			mark2.position - Vector2(0,200),1.5
		)

func _physics_process(delta: float) -> void:
	velocity = Vector2(0,50)
	
	move_and_slide()
