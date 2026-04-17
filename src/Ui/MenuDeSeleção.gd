extends PanelContainer

@onready var item_list: ItemList = $BoxContainer/VBoxContainer/ItemList

func _on_item_list_item_selected(index: int) -> void:
	print(index)
	ManagerEstruturas.estruturaSelecionada = (
		BaseDeDados.pegar_bloco(item_list.get_item_text(index))
	)
	ManagerEstruturas.ItemTrocado = true

func _on_item_list_empty_clicked(_at_position: Vector2, _mouse_button_index: int) -> void:
	ManagerEstruturas.estruturaSelecionada = null
	ManagerEstruturas.ItemTrocado = true
