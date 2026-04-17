extends HBoxContainer

class_name CamadaDoMenu

#var Camadas:Array[Array] = [
	#["Cobre","Chumbo","Carvão","Areia","Silicio"],
	#["Titanio","Torio","Liga De Surto","Tecido De Fase","Plastanio"],
	#["Piratita","Composto Explosivo",]
#]
var camadas:Dictionary = {
	0: {
		0: "Cobre",
		1: "Chumbo",
		2: "Carvão",
		3: "Areia",
	},
	1: {
		0: "Silicio",
		1: "Titanio",
		2: "Torio",
		3: "Liga De Surto",
	},
	2: {
		0: "Tecido De Fase",
		1: "Plastanio",
		2: "Piratita",
		3: "Composto Explosivo",
	},
	3: {
		0: "",
		1: "",
		2: "",
		3: "",
	}
}
var Labels:Array[Label]

func _ready() -> void:
	for child:Control in get_children():
		if child is Label:
			Labels.append(child)

@export var Camada:int

func atualizar() -> void:
	print("Atualizar 2")
	for i:int in range(Labels.size()):
		var label:Label = Labels.get(i)
		var CamadaAtual:Dictionary = camadas.get(Camada,{0:""})
		var NomeDoMaterial:String = CamadaAtual.get(i)
		print("lilalilum ", NomeDoMaterial)
		var texto:String
		if NomeDoMaterial != "":
			texto = "12k"
		else:
			texto = ""
		label.text = texto
