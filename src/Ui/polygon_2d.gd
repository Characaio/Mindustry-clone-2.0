extends Polygon2D

var Cor: Vector3

func _ready() -> void:
	TeamHandler.connect("time_mudou",mudar_cor)
	mudar_cor(TeamHandler.TimeAtual)

func mudar_cor(_Time:Dictionary) -> void:
	var tempCor:Color = _Time.get("CorDoTime")
	Cor = Vector3(tempCor.r,tempCor.g,tempCor.b)

func _process(_delta: float) -> void:
	set_instance_shader_parameter("hp",
	1-(float(GeneralInformation.playerAtual.VidaAtual)/
	float(GeneralInformation.playerAtual.VidaMaxima))
	)

	set_instance_shader_parameter("color_low",
	Cor/2)
	set_instance_shader_parameter("color_high",
	Cor)
	
	
