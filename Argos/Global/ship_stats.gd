extends Node

var hp: int = 100
var hp_max: int = 100
var supplies:int = 100
var supplies_max: int = 800
var morale: int = 100
var morale_max: int = 100
var fuel: int = 10
var fuel_max: int = 10
var pods: int = 1890
var armor: int = 0
var armor_buff = 0.00

#func add_supplies(amount):
	#supplies += amount + (amount * scout_perk_buff)
#func remove_supplies(amount):
	#supplies-= amount	
#func expand_supplies(amount):
	#max_supplies += amount
#func give_engineer_perk():
	#engineer_perk += 1
	#max_supplies = 100 + (100 * engineer_perk)
#func give_scout_perk():
	#scout_perk += 1
	#scout_perk_buff += 0.05
#func meteor(amount):
	#ship_health -= amount - (amount * armor_buff)
	#morale -= 5
func repair_ship():
	if supplies >= 20 and hp < hp_max:
		hp += 5
		supplies -= 20
#func upgrade_ship():
	#ship_health += 10
	#ship_max_health += 10
	#armor += 5
	#armor_buff+= 0.05
	#supplies -= 100
func ship_check():
	pass
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	ship_check()
