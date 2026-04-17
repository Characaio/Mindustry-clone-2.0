extends VBoxContainer

class_name MenuDosMateriais

@onready var cobre: Label = $HBoxContainer/HBoxContainer/Cobre
@onready var chumbo: Label = $HBoxContainer/HBoxContainer2/Chumbo
@onready var carvão: Label = $HBoxContainer/HBoxContainer3/Carvão
@onready var areia: Label = $HBoxContainer/HBoxContainer4/Areia
@onready var vidro: Label = $HBoxContainer2/HBoxContainer/Vidro
@onready var grafite: Label = $HBoxContainer2/HBoxContainer2/Grafite
@onready var titanio: Label = $HBoxContainer2/HBoxContainer3/Titanio
@onready var silicio: Label = $HBoxContainer2/HBoxContainer4/Silicio
@onready var plastanio: Label = $HBoxContainer3/HBoxContainer/Plastanio
@onready var torio: Label = $HBoxContainer3/HBoxContainer2/Torio
@onready var sucata: Label = $HBoxContainer3/HBoxContainer3/Sucata
@onready var esporos: Label = $HBoxContainer3/HBoxContainer4/Esporos
@onready var composto_explosivo: Label = $"HBoxContainer4/HBoxContainer/Composto Explosivo"
@onready var liga_de_surto: Label = $"HBoxContainer4/HBoxContainer2/Liga De Surto"
@onready var tecido_de_fase: Label = $"HBoxContainer4/HBoxContainer3/Tecido De Fase"
@onready var piratita: Label = $HBoxContainer4/HBoxContainer4/Piratita




var Materiais:Dictionary[String,int] = {
	"Cobre":0,
	"Chumbo":0,
	"Carvão":0,
	"Areia":0,
	
	"Vidro":0,
	"Grafite":0,
	"Titanio":0,
	"Silicio":0,
	
	"Plastanio":0,
	"Torio":0,
	"Sucata":0,
	"Esporos":0,
	
	"Composto Explosivo":0,
	"Liga De Surto":0,
	"Tecido De Fase":0,
	"Piratita":0,
}

var escolhas:Dictionary[String,Label]
var labels:Array[Label]
@onready var menu_do_nucleo:FoldableContainer = %"Menu Do Nucleo"

var HBoxes:Array[CamadaDoMenu]

func _ready() -> void:
	escolhas = {
	"Cobre":cobre,
	"Chumbo":chumbo,
	"Carvão":carvão,
	"Areia":areia,
	
	"Vidro":vidro,
	"Grafite":grafite,
	"Titanio":titanio,
	"Silicio":silicio,
	
	"Plastanio":plastanio,
	"Torio":torio,
	"Sucata":sucata,
	"Esporos":esporos,
	
	"Composto Explosivo":composto_explosivo,
	"Liga De Surto":liga_de_surto,
	"Tecido De Fase":tecido_de_fase,
	"Piratita":piratita,
	}
	
	for key in GeneralInformation.ArmazemDosTimes.keys():
		GeneralInformation.ArmazemDosTimes.set(
			key,
			Materiais.duplicate(true)
		)
	TeamHandler.connect("time_mudou",arrumar_materiais)

func arrumar_materiais(time:Dictionary) -> void:
	var item:Dictionary = GeneralInformation.ArmazemDosTimes.get(time.get("Nome"))
	for key:String in item.keys():
		print(key)
		var label:Label = escolhas.get(key)
		label.text = str(item.get(key))


func atualizar() -> void:
	var item:Dictionary = GeneralInformation.ArmazemDosTimes.get(
		TeamHandler.TimeAtual.get("Nome")
		)
	for key:String in item.keys():
		print(key)
		var label:Label = escolhas.get(key)
		label.text = str(item.get(key))
