extends Control
@onready var hoverbox = $ship_hover_heads

func _ready() -> void:
	pass
	
func _on_s_1b_1_mouse_entered() -> void:
	hoverbox.visible = true
	hoverbox.roomname = $"Control/PanelContainer/MapBox/VBoxContainer/Sector 1/VBoxContainer/VBoxContainer/S1B1".text
	hoverbox.boxposition = get_global_mouse_position()


func _on_s_1b_2_mouse_entered() -> void:
	hoverbox.visible = true	
	hoverbox.roomname = $"Control/PanelContainer/MapBox/VBoxContainer/Sector 1/VBoxContainer/VBoxContainer/S1B2".text
