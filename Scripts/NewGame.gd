extends Node2D

@onready var EthericType = $CanvasLayer/PAUSE/EthericType
@onready var statsLabel = $CanvasLayer/PAUSE/Label
@onready var pauseManager = $CanvasLayer/PAUSE
@onready var powerManager = $CanvasLayer/POWERS
@onready var levelHolder = $LevelHolder
@onready var canvasModulate = $CanvasModulate
#@onready var iris = $CanvasLayer/Iris
@onready var irisAnimator = $CanvasLayer/AnimationPlayer
@onready var tween = create_tween().bind_node(self)

var damage = 0
var HP = 3
signal playerDeath
signal levelComplete

var score = 0
var kills = 0
var hits = 0
var submits = 0

#var irisRadius = 1024

var levelSelect = true
var currentLevel = "levelSelect"
var currentWorld = "World1"

@onready var gruntTemplate = load("res://Scenes/Grunt.tscn")
@onready var WizardTemplate = load("res://Scenes/Wizard.tscn")
@onready var LuisTheBoss = load("res://Scenes/LuisTheBoss.tscn")
@onready var lightProp = load("res://Scenes/LightProp.tscn")
@onready var alphaTemplate = load("res://Scenes/Alpha.tscn")
@onready var slimeTemplate = load("res://Scenes/Slime.tscn")
@onready var bonusTemplate = load("res://Scenes/Bonus.tscn")

@onready var waveTimer = $WaveTimer
var Round = []
var waves = []
var currentRound = 0
var currentWave = 0

func _ready():
	EthericType.grab_focus()
	for node in get_tree().get_nodes_in_group("Levels"): node.updateInfo()
	tween.stop()

func _process(_delta):
	statsLabel.text = "DAMAGE: %s\nSCORE: %s\nKILLS: %s\nHITS: %s\nSUBMITS: %s\nWAVE: %s\nLEVEL: %s\nWORLD: %s" % [damage,score,kills,hits,submits,currentWave,currentLevel,currentWorld]
#	iris.material.set("shader_parameter/r",irisRadius)

func _on_LineEdit_text_entered(new_text : String):
	submits += 1
	EthericType.text = ""
	
	if pauseManager.hit(new_text): return
#	if WordManager.paused: return
	
	#POWER SELECTION
	if currentLevel == "powerSelect":
		if new_text.to_upper() == "BACK":
			currentLevel = "levelSelect"
			powerManager.hidePowerSelect()
			return
		
		powerManager.selectPower(new_text)
		return
	
	#LEVEL SELECT
	if currentLevel == "levelSelect":
		if new_text.to_upper() == powerManager.word.to_upper():
			currentLevel = "powerSelect"
			powerManager.showPowerSelect()
			return
		
		for node in get_tree().get_nodes_in_group(currentWorld):
			if node.word.to_upper() == new_text.to_upper():
				if !node.hit(): return
				
				if node.isTechnical:
					moveLevelHolder(node.worldMovement)
					currentWorld = node.level
					return
				
				currentLevel = node.level
				currentWave = 0
				currentRound = 0
				damage = 0
#				levelSelect = false
				startLevel()
				return
	
	#ACTUAL GAMEPLAY
	powerManager.hit(new_text)
	
	for node in get_tree().get_nodes_in_group("validTargets"):
		if node.word.to_upper() == new_text.to_upper():
			hits += 1
			node.hit()
	for node in get_tree().get_nodes_in_group("Enemies"):
		if node.position.x > 1258 || node.position.y > 700 || node.position.y < 0: continue
		if node.word.to_upper() == new_text.to_upper():
			hits += 1
			node.hit()
		
		waveEnd()

func moveLevelHolder(dist : Vector2):
	if tween:
		tween.kill()
		tween = create_tween().bind_node(self)
		tween.stop()
	
	tween.tween_property(levelHolder,"position",levelHolder.position + dist,1).set_trans(Tween.TRANS_QUAD)
	tween.play()

func waveEnd():
	await get_tree().process_frame
	if get_tree().get_nodes_in_group("Enemies").size() == 0 && waveTimer.is_stopped():
		currentWave += 1
		waveTimer.start()
		print('WAVE CLEARED!')

func startLevel():
	if !LevelManager.levels.keys().has(currentLevel):
		print("MISSING LEVEL!")
		endRound()
		return
	Round = LevelManager.levels[currentLevel][currentRound]
	
	EthericType.editable = false
	get_tree().paused = true
	irisAnimator.play("closeIris")
	await irisAnimator.animation_finished
	
	levelHolder.visible = false
	clearPropsAndEnemies()
	produceRound()
	powerManager.beginAllCooldowns()
#	produceProps(LevelManager.levels[currentLevel][2])

	irisAnimator.play("openIris")
	await irisAnimator.animation_finished
	EthericType.editable = true
	get_tree().paused = false

func produceRound():
#	if levelSelect: return
	
	currentWave = 0
	waveTimer.wait_time = Round[1]
	waves = Round[2]
	produceWave(waves[currentWave],Round[0])
	if Round.size() > 3: produceProps(Round[3][currentWave])

func produceProps(propList : Array):
	for n in propList:
		if n[0] == "darkness":
			canvasModulate.visible = true
#			canvasModulate.color = n[1]
			continue
		
		var newProp
		match n[0]:
			_: newProp = lightProp.instantiate()
		
		var newStats = n[1].keys()
		for k in newStats:
			if !(k in newProp): continue
			newProp.set(k,n[1][k])
		
		add_child(newProp)

func produceWave(wave : Array, blanks : int):
	var newPos = WordManager.spawnPos.duplicate()
	var waveSize = 0
	var enemies = []
	
	for n in wave:
		waveSize += n[1]
		var newEnemy
		match n[0]:
			"wizard": newEnemy = WizardTemplate.instantiate()
			"luis": newEnemy = LuisTheBoss.instantiate()
			"alpha": newEnemy = alphaTemplate.instantiate()
			"slime": newEnemy = slimeTemplate.instantiate()
			"bonus": newEnemy = bonusTemplate.instantiate()
			_: newEnemy = gruntTemplate.instantiate()
		
		var newStats = n[2].keys()
		for k in newStats:
			if !(k in newEnemy): continue
			newEnemy.set(k,n[2][k])
		
		enemies.append(newEnemy)
		for m in (n[1] - 1):
			var newEnemDupe = newEnemy.duplicate()
			enemies.append(newEnemDupe)
		
	newPos.resize(waveSize + blanks)
	newPos.shuffle()
	
	enemies.shuffle()
	for e in enemies.size():
		add_child(enemies[e])
		enemies[e].position = newPos[e]
		enemies[e].death.connect(_on_Enemy_death)
		enemies[e].reachedEnd.connect(_on_Enemy_reachedEnd)
		enemies[e].startMarch()

func produceEnemies(wave : Array):
	var enemies = []
	
	for n in wave:
		var newEnemy
		match n[0]:
			"wizard": newEnemy = WizardTemplate.instantiate()
			"luis": newEnemy = LuisTheBoss.instantiate()
			"alpha": newEnemy = alphaTemplate.instantiate()
			"slime": newEnemy = slimeTemplate.instantiate()
			_: newEnemy = gruntTemplate.instantiate()
		
		var newStats = n[2].keys()
		for k in newStats:
			if !(k in newEnemy): continue
			newEnemy.set(k,n[2][k])
		
		enemies.append(newEnemy)
		for m in (n[1] - 1):
			var newEnemDupe = newEnemy.duplicate()
			enemies.append(newEnemDupe)
	
	for e in enemies.size():
		add_child(enemies[e])
		enemies[e].death.connect(_on_Enemy_death)
		enemies[e].reachedEnd.connect(_on_Enemy_reachedEnd)
		enemies[e].startMarch()
	
	return enemies

func _on_wave_timer_timeout():
	if currentWave < waves.size(): produceWave(waves[currentWave],Round[0])
	else: endRound()

func endRound():
	print("ROUND END!")
	LevelManager.levelScores[currentLevel] = score
	for node in get_tree().get_nodes_in_group("Levels"): node.updateInfo()
	emit_signal("levelComplete")

func restartLevel():
	score = 0
	currentRound = 0
	currentWave = 0
	damage = 0
	startLevel()

func exitLevel():
	waveTimer.stop()
#	levelSelect = true
	currentLevel = "levelSelect"
	score = 0
	irisAnimator.play("closeIris")
	await irisAnimator.animation_finished
	levelHolder.visible = true
	canvasModulate.visible = false
	clearPropsAndEnemies()
	powerManager.endAllCooldowns()
	get_tree().paused = false
	irisAnimator.play("openIris")

func clearPropsAndEnemies():
	for node in get_tree().get_nodes_in_group("Enemies"): node.queue_free()
	for node in get_tree().get_nodes_in_group("Props"): node.queue_free()

func _on_Enemy_death(value : int):
	score += value
	kills += 1

func _on_Enemy_reachedEnd():
	damage += 1
	
	if !(damage < HP):
		emit_signal("playerDeath")
#		WordManager.paused = true
		get_tree().paused = true
		return
	
	waveEnd()
