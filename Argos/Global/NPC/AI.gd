extends Node

#Npc Stats
const first_name = "Isan"
const full_name = null
var corrupt_ai = true
var corruption_lvl = 0
var level:int = 1
var relationship:int = 1
var romance_check:bool = false
var perk_level1:bool = true
var perk_level3:bool = false
var perk_level5:bool = false
var perk_level6:bool = false
var perk_buff:float = 0.05
var exp_tolvl:int = 4

func corrupt(): #change the romance flag, your gf breaks up with you :(
	if corrupt_ai == false:
		corrupt_ai = true
	elif corrupt_ai == true:
		corrupt_ai = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
