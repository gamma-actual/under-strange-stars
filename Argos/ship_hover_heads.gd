extends Control

@onready var roomlabel = $RoomNameLabel
@onready var blurbo = $RichTextLabel
@onready var hexnumbers = $HexNumbers
@export var roomname: String
@export var boxposition: Vector2
var rrrandom : int

func _ready() -> void:
	pass
func _process(delta: float) -> void:
	roomlabel.text = roomname
	hexnumbers.text = str(rrrandom)
	if self.visible == false:
		roomlabel.visible_characters = 0
		blurbo.visible_characters = 0
	elif self.visible == true:
			self.position = boxposition
			roomlabel.visible_characters += 1
			blurbo.visible_characters += 1

func _on_mouse_exited() -> void:
	self.visible = false

func _on_visibility_changed() -> void:
	rrrandom = randi_range(111111111 , 999999999)
