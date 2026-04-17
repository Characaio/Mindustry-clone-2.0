extends AbstractTurret

class_name Duo

func _init() -> void:
	super()
	rotacionavel = false
	substituivel = true
	quantidadeDeBalasAtiradas = 4
	TipoDeRajada = RajadaUnica
	cooldownEntreRajadas = 0.2
	cooldownEntreTiros = 2
	cooldownEntreBalas = 0.15
	GrauDoTiro = GrausDaRajada.get(TipoDeRajada-1)
	tamanho = Tamanhos.get("1x1")
	VidaMaxima = 25
	
