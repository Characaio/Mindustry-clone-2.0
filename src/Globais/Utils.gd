extends Node

signal liberar_orfãos

func liberar_nodes_orfãos() -> void:
	emit_signal("liberar_orfãos")

enum {
	CamadaDoPlayer = 1,
	CamadaDosBlocosAmigos = 2,
	CamadaDosTirosInimigos = 3,
	CamadaDosTirosAmigos = 4,
	CamadaDosInimigos = 5,
	CamadaDosBlocosInimigos = 6
}
func criar_linha(PosiçãoBasica:Vector2, PosiçãoFinal:Vector2) -> Line2D:
	var linha:Line2D = Line2D.new()
	linha.add_point(PosiçãoBasica)
	linha.add_point(PosiçãoFinal)
	linha.default_color = Color8(255,0,0)
	linha.width = 2
	return linha
