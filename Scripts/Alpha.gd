extends "res://Scripts/Grunt.gd"

@export var betaTemplate = ["grunt",1,{"speed":64}]
@export var betaNumber = 1
@export var betaTriggerDistRatio = 0.75
var betaTriggerDist
@export var betaSpawnDist = 64
var hasSpawned = false

func customReady():
	betaTriggerDist = ((endScreen - endPos) * betaTriggerDistRatio) + endPos

func summonMinions():
	if betaNumber < 0: return
	var newWave = []
	var angleRatio = (2 * PI) / betaNumber
	
	for n in betaNumber:
		var newBeta = betaTemplate.duplicate(true)
		newBeta[2]["position"] = Vector2((cos(angleRatio * n) * betaSpawnDist) + position.x,(sin(angleRatio * n) * betaSpawnDist) + position.y)
		newWave.append(newBeta)
	
	get_parent().produceEnemies(newWave)

func trigger():
	if !hasSpawned && position.x < betaTriggerDist:
		print("ALPHA TRIGGERED!")
		hasSpawned = true
		summonMinions()
