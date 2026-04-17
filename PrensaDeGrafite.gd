extends AbstractFactory

class_name PrensaDeGrafite

func _init() -> void:
	tamanho = Tamanhos.get("2x2")
	rotacionavel = false
	VidaMaxima = 25
	MaterialDeOutput = "Grafite"
	MaterialDeInput = "Carvão"
	Quantidade = 2
	FabricarTime = 2.5
	super()
