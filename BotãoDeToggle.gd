@tool
extends Button

class_name ToggleButton

@export_group("Border Radius")

@export var Top_Right:int
@export var Top_Left:int
@export var Bottom_Right:int
@export var Bottom_Left:int

@export_group("Lado Para Negar")
@export var LadoEsquerdo:bool
@export var LadoDireito:bool

const ABOUT = preload("uid://bhuq88ae0itep")

func _ready() -> void:
	atualizar_botão()

#TODO terminar os outros style box, panel, hover, pressed, esssas cacetas tlgd?

func atualizar_botão() -> void:
	toggle_mode = true
	icon = ABOUT
	icon_alignment = HORIZONTAL_ALIGNMENT_LEFT
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	var stylebox:StyleBoxFlat = get_theme_stylebox("normal").duplicate(true)
	var stylebox2:StyleBoxFlat = get_theme_stylebox("pressed").duplicate(true)
	var stylebox3:StyleBoxFlat = get_theme_stylebox("hover").duplicate(true)
	var stylebox4:StyleBoxFlat = get_theme_stylebox("hover_pressed").duplicate(true)
	var stylebox5:StyleBoxFlat = get_theme_stylebox("focus").duplicate(true)
	add_theme_stylebox_override("normal",arrumar_bordas(stylebox))
	add_theme_stylebox_override("pressed",arrumar_bordas(stylebox2))
	add_theme_stylebox_override("hover",arrumar_bordas(stylebox3))
	add_theme_stylebox_override("hover_pressed",arrumar_bordas(stylebox4))
	add_theme_stylebox_override("focus",arrumar_bordas(stylebox5))

func arrumar_bordas(stylebox:StyleBoxFlat) -> StyleBoxFlat:
	stylebox.corner_radius_bottom_left = Bottom_Left
	stylebox.corner_radius_bottom_right = Bottom_Right
	stylebox.corner_radius_top_left = Top_Left
	stylebox.corner_radius_top_right = Top_Right
	stylebox.corner_detail = 1
	if LadoDireito:
		stylebox.border_width_right = 0
	else:
		stylebox.border_width_right = 3
	if LadoEsquerdo:
		stylebox.border_width_left = 0
	else:
		stylebox.border_width_left = 3
	stylebox.border_width_top = 3
	stylebox.border_width_bottom = 3
	stylebox.border_color = Color.from_string("4b4b4b",Color.WHITE)
	return stylebox
	
	
func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		atualizar_botão()
		
