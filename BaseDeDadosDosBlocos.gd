extends Node

class_name BaseDeDadosDosBlocos

var baseDeDados:Dictionary[String,DefiniçãoDeBloco] 

const IdParaNome:Dictionary[int,String] = {
	0:"null",
	1:"Broca",
	2:"Esteira",
	3:"Nucleo",
	4:"Duo",
	5:"PrensaDeGrafite"
}

func _ready() -> void:
	print("aaaa")
	var dir = DirAccess.open("res://src/Blocos/BlocosCriados/")
	for file in dir.get_files():
		if file.ends_with(".tres"):
			var bloco:DefiniçãoDeBloco = load(
				"res://src/Blocos/BlocosCriados/" + file
			)
			baseDeDados.set(bloco.Nome,bloco)

func pegar_bloco(NomeDoBloco:String) -> PackedScene:
	print(NomeDoBloco)
	if NomeDoBloco == "null":
		return null
	
	var bloco:DefiniçãoDeBloco = baseDeDados.get(NomeDoBloco)
	return bloco.Cena
