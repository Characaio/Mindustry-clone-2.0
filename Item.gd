extends Node2D

class_name Item

var TipoDeItem:String
var progresso:float
var LadoDeOrigem:Vector2
var SpriteDoItem:Sprite2D

func _init(tipoDoItem:String, ladoDeOrigem:Vector2) -> void:
	TipoDeItem = tipoDoItem
	progresso = 0
	LadoDeOrigem = ladoDeOrigem
	SpriteDoItem = ManagerOre.pegar_sprite_via_string(TipoDeItem)
	SpriteDoItem.scale = Vector2(0.55,0.55)
	SpriteDoItem.z_index = 2
	add_child(SpriteDoItem)
