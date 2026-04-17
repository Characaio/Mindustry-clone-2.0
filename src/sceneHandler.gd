extends Node

class_name SceneHandler

var mundo:Window
var mundo2D:Node
var mundo3D:Planeta

enum PossiveisCenas {
	Cena2D = 0,
	Cena3D = 1
}

var CenaAtual:PossiveisCenas

func _ready() -> void:
	GeneralInformation.settar_scene_handler(self)
	mundo = get_tree().root
	CenaAtual = PossiveisCenas.Cena2D
	mundo2D = get_tree().current_scene
	mundo3D = preload("res://src/Planeta.tscn").instantiate()
	
func mudar_cena() -> void:
	if CenaAtual == PossiveisCenas.Cena2D:
		print(get_viewport().get_camera_2d())
		print(get_viewport().get_camera_3d())
		
		get_tree().change_scene_to_file("res://src/Planeta.tscn")
		mundo3D.camera.current = true
		#mundo.remove_child(mundo2D)
		CenaAtual = PossiveisCenas.Cena3D
		#mundo.add_child(mundo3D)
	else:
		print(get_viewport().get_camera_2d())
		print(get_viewport().get_camera_3d())
		get_tree().change_scene_to_file("res://src/node.tscn")
		mundo3D.camera.current = false
		#mundo.remove_child(mundo3D)
		CenaAtual = PossiveisCenas.Cena2D
		#mundo.add_child(mundo2D)
	
