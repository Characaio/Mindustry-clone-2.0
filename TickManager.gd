extends Node

signal TickPlanejamento
signal TickExecucao

var tickRate:float = 240
var tickCount:int = 0
var accumator:float = 0

func _physics_process(delta: float) -> void:
	accumator += delta
	
	if accumator >= 1.0/tickRate:
		accumator = 0
		tickCount += 1
		emit_signal("TickPlanejamento")
		emit_signal("TickExecucao")
