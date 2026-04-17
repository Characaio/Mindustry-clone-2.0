extends AbstractCore

class_name BasicCore

func _init() -> void:
	super()
	rotacionavel = false
	tamanho = Tamanhos.get("3x3")
	armazenamentoDoNucleo = 3000
	VidaMaxima = 15
	armazemDoTime = GeneralInformation.ArmazemDosTimes.get(
		TeamHandler.TimeAtual.get("Nome")
		)
	
