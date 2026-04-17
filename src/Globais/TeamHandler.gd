extends Node

enum {
	Crux = 1,
	Sharded  = 2
}

var TimeAtual:Dictionary
var TimeAtualEmNumero:int
var Times:Dictionary[int,Dictionary] = {
	1 : {
		"Nome": "Crux",
		"CorDoTime": Color.from_string("F25555",Color.WHITE),
		"CorHighlight": Color.from_string("FC8E6C",Color.WHITE),
		"CorBase": Color.from_string("F25555",Color.WHITE),
		"CorSombra": Color.from_string("A04553",Color.WHITE),
		"Numero": 1,
		"Icone": preload("uid://5usah8mmoqu7")
	},
	2 : {
		"Nome": "Sharded", 
		"CorDoTime": Color.from_string("FFD37F",Color.WHITE),
		"CorHighlight": Color.from_string("FFD37F",Color.WHITE),
		"CorBase": Color.from_string("EAB678",Color.WHITE),
		"CorSombra": Color.from_string("D4816B",Color.WHITE),
		"Numero": 2,
		"Icone": preload("uid://c1k4bmkna8323")
	},
	3 : {
		"Nome": "Malis",
		"CorDoTime": Color.from_string("#A27CE5",Color.WHITE),
		"CorHighlight": Color.from_string("C7A4F5",Color.WHITE),
		"CorBase": Color.from_string("896FD6",Color.WHITE),
		"CorSombra": Color.from_string("504CBA",Color.WHITE),
		"Numero": 3,
		"Icone": preload("uid://diogdss8wqbsa")
	},
	4: {
		"Nome": "Green",
		"CorDoTime": Color.from_string("54D67D",Color.WHITE),
		"CorHighlight": Color.from_string("96F58C",Color.WHITE),
		"CorBase": Color.from_string("54D67D",Color.WHITE),
		"CorSombra": Color.from_string("28785C",Color.WHITE),
		"Numero": 4,
		"Icone": preload("uid://d30m3e2k3kmwf")
	},
	5: {
		"Nome": "Blue",
		"CorDoTime": Color.from_string("6C87FD",Color.WHITE),
		"CorHighlight": Color.from_string("85CAF9",Color.WHITE),
		"CorBase": Color.from_string("6C87FD",Color.WHITE),
		"CorSombra": Color.from_string("3B3392",Color.WHITE),
		"Numero": 5,
		"Icone": preload("uid://cldbiwupeyrd5")
	},
	6 : {
		"Nome": "Derelict",
		"CorDoTime": Color.from_string("4d4e58",Color.WHITE),
		"CorHighlight": Color.from_string("4d4e58",Color.WHITE),
		"CorBase": Color.from_string("423D44",Color.WHITE),
		"CorSombra": Color.from_string("2F272B",Color.WHITE),
		"Numero": 6,
		"Icone": preload("uid://lfx6eqykk3ty")
	},
	
}

signal time_mudou(time)

func _ready() -> void:
	TimeAtual = Times.get(Crux)
	TimeAtualEmNumero = Crux
	
func mudar_de_time() -> void:
	TimeAtual = Times.get(TimeAtualEmNumero+1,Times.get(1))
	GeneralInformation.playerAtual.time = TimeAtual
	TimeAtualEmNumero = TimeAtual.get("Numero")
	GeneralInformation.playerAtual.atualizar_coisas_do_time()
	emit_signal("time_mudou",TimeAtual)

	
