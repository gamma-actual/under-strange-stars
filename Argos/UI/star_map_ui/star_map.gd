extends Node2D

@onready var ship = $Ship2
@onready var destination = $Start
@onready var dialog_player : DialogPlayer = $DialogPlayer
@onready var dialog_data := load("res://Sprouty.tres")
@export var speed := 0.05
var morale = 80
var morale_max = 100
var turns_left = 10


func move_ship() -> void:
	var dir: Vector2 = (destination.position - ship.position)
	ship.position += dir * speed

func start_game():
	ShipStats.hp = 80
	ShipStats.supplies = 20
	morale = 80
func game_over():
	if ShipStats.hp <= 0:
		$Label9.visible = true
	#$Event1/Event1Button.disabled = false
	#$Start/StartButton.disabled = true

func first_event():
	ShipStats.hp = ShipStats.hp - 10
	ShipStats.supplies = ShipStats.supplies + 20
	#$Event1/Event1Button.disabled = true
	
func _ready() -> void:
	$Label2.text = str(ShipStats.hp) + "/" + str(ShipStats.hp_max)
	$Label4.text = str(ShipStats.supplies) + "/" + str(ShipStats.supplies_max)
	$Label8.text = str(Engineer.relationship_lvl)
	
func _process(delta: float) -> void:
	$Label2.text = str(ShipStats.hp) + "/" + str(ShipStats.hp_max)
	$Label4.text = str(ShipStats.supplies) + "/" + str(ShipStats.supplies_max)
	$Label8.text = str(Engineer.relationship_lvl)
	move_ship()
	game_over()


func _on_repair_pressed() -> void:
	ShipStats.repair_ship()

func _on_start_button_pressed() -> void:
	start_game()
	dialog_player.set_dialog(dialog_data, "START")
	dialog_player.start()
	destination = $Start
	$Event1/Event1Button.disabled = false
	
func _on_event_1_button_pressed() -> void:
	dialog_player.set_dialog(dialog_data, "EVENT1")
	dialog_player.start()
	destination = $Event1
	$Event21/Event21Button.disabled = false
	$Event22/Event22Button.disabled = false
	$Event1/Event1Button.disabled = true

func _on_event_21_button_pressed() -> void:
	dialog_player.set_dialog(dialog_data, "EVENT21")
	dialog_player.start()
	destination = $Event21
	$Event21/Event21Button.disabled = true
	$Event22/Event22Button.disabled = true
	$Event31/Event31Button.disabled = false
	$Event32/Event32Button.disabled = false
	
func _on_event_22_button_pressed() -> void:
	destination = $Event22
	$Event21/Event21Button.disabled = true
	$Event22/Event22Button.disabled = true
	$Event33/Event33Button.disabled = false
	$Event34/Event34Button.disabled = false


func _on_event_31_button_pressed() -> void:
	dialog_player.set_dialog(dialog_data, "EVENT31")
	dialog_player.start()
	destination = $Event31
	$Event31/Event31Button.disabled = true
	$Event32/Event32Button.disabled = true
	$Event41/Event41Button.disabled = false

func _on_event_32_button_pressed() -> void:
	destination = $Event32
	$Event31/Event31Button.disabled = true
	$Event32/Event32Button.disabled = true
	$Event42/Event42Button.disabled = false

func _on_event_33_button_pressed() -> void:
	destination = $Event33
	$Event33/Event33Button.disabled = true
	$Event34/Event34Button.disabled = true
	$Event43/Event43Button.disabled = false
	$Event44/Event44Button.disabled = false

func _on_event_34_button_pressed() -> void:
	destination = $Event34
	$Event33/Event33Button.disabled = true
	$Event34/Event34Button.disabled = true
	$Event44/Event44Button.disabled = false
func _on_event_41_button_pressed() -> void:
	dialog_player.set_dialog(dialog_data, "EVENT41")
	dialog_player.start()
	destination = $Event41
	$Event41/Event41Button.disabled = true
	$Event51/Event51Button.disabled = false

func _on_event_42_button_pressed() -> void:
	destination = $Event42
	$Event42/Event42Button.disabled = true
	$Event51/Event51Button.disabled = false

func _on_event_43_button_pressed() -> void:
	destination = $Event43
	$Event43/Event43Button.disabled = true
	$Event44/Event44Button.disabled = true
	$Event52/Event52Button.disabled = false

func _on_event_44_button_pressed() -> void:
	destination = $Event44
	$Event43/Event43Button.disabled = true
	$Event44/Event44Button.disabled = true
	$Event52/Event52Button.disabled = false

func _on_event_51_button_pressed() -> void:
	dialog_player.set_dialog(dialog_data, "EVENT51")
	dialog_player.start()
	destination = $Event51
	$Event51/Event51Button.disabled = true
	$Event61/Event61Button.disabled = false

func _on_event_52_button_pressed() -> void:
	destination = $Event52
	$Event52/Event52Button.disabled = true
	$Event62/Event62Button.disabled = false

func _on_event_61_button_pressed() -> void:
	destination = $Event61
	$Event61/Event61Button.disabled = true
	$Event7/Event7Button.disabled = false

func _on_event_62_button_pressed() -> void:
	destination = $Event62
	$Event62/Event62Button.disabled = true
	$Event7/Event7Button.disabled = false


func _on_event_7_button_pressed() -> void:
	destination = $Event7
