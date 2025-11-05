extends "res://Scripts/Grunt.gd"

@export var betaTemplate = ["grunt",1,{"speed":48,"textColor":Color.YELLOW}]
@export var betaNumber = 1
@export var betaSpawnDist = 64

func summonMinions():
	if betaNumber < 0: return
	var newWave = []
	var angleRatio = (2 * PI) / betaNumber
	
	for n in betaNumber:
		var newBeta = betaTemplate.duplicate(true)
		newBeta[2]["position"] = Vector2((cos(angleRatio * n) * betaSpawnDist) + position.x,(sin(angleRatio * n) * betaSpawnDist) + position.y)
		newWave.append(newBeta)
	
	var newMinions = get_parent().produceEnemies(newWave)
	for n in newMinions:
		n.bash()

func cueDeath():
	summonMinions()
	queue_free()
