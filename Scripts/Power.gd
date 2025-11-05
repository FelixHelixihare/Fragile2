extends Control

#@onready var wordHolder = $WordHolder
#@onready var cooldownTimer = $Cooldown
@onready var icon = $TextureProgressBar
#var onCooldown = false
@export var word = "Bash"
@export var effect = "Bash"
@export var cooldown = 10
@export var passive = false

var cycle = 100

func beginCooldown():
	cycle = 0
	icon.value = 0
func endCooldown():
	cycle = cooldown
	icon.value = 100

func applyTextures():
	if WordManager.Powers[effect].has("frontTexture"): icon.texture_progress = WordManager.Powers[effect].frontTexture
	if WordManager.Powers[effect].has("backTexture"): icon.texture_under = WordManager.Powers[effect].backTexture

func hit(new_text : String):
	if passive: return false
	if cycle < cooldown: return false
	if new_text.to_upper() == word.to_upper():
#		print("KABLANG!")
		cycle = 0
		return true
	return false

func _process(delta):
	if cycle < cooldown: cycle += delta
#	icon.material.set_shader_parameter("r",1 - (newCycle / cooldown))
	icon.value = (cycle / cooldown) * 100
	
