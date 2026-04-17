extends AbstractConveyor

class_name BasicConveyor
@onready var label: Label = $Label


func _init() -> void:
	super()
	rotacionavel = true
	substituivel = true
	tamanho = Tamanhos.get("1x1")
	limite = 3
	VidaMaxima = 15
	cooldownParaAçãoLimite = 0.2


func _physics_process(_delta: float) -> void:
	super(_delta)
	label.text = str(armazenamento)
