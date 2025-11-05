extends Node2D

@onready var EthericType = $CanvasLayer/EthericType
@onready var enemyHolder = $Enemies
@onready var information = $CanvasLayer/Label
var enemyTemplates = []
var shardEmitter
@export var wave = 0
var waves = [
	[[6,0,0],[0,0,0],[0,0,0],[0]],
	[[6,0,0],[2,0,0],[0,0,0],[0]],
	[[5,1,0],[2,0,0],[1,0,0],[0]],
	[[6,2,0],[2,0,0],[0,0,0],[0]],
	[[8,0,1],[3,0,0],[0,1,0],[0]],
	[[8,2,0],[3,1,0],[2,1,0],[0]],
	[[8,1,1],[3,1,0],[0,0,0],[0]],
	[[10,2,1],[4,2,0],[1,0,0],[0]],
	[[10,0,2],[4,1,1],[0,0,0],[0]],
	[[12,5,0],[4,0,2],[2,1,0],[0]],
	[[6,0,0],[2,0,0],[0,0,0],[1]]
]
@onready var menuHolder = $CanvasLayer/MainMenu
@onready var upgradePanel = $CanvasLayer/UPGRADES
@onready var powerWords = [$CanvasLayer/HBoxContainer/BASH,$CanvasLayer/HBoxContainer/BLAST,$CanvasLayer/HBoxContainer/DECIMATE]

#PLAYER STATS
var health = 1
var score = 0
@onready var player = $Player
var playerSharder

var gruntSpeedMod = [1,1,1]
var wizardSpeedMod = [1,1,1]
var runnerSpeedMod = [1,1,1]
var gruntAmountMod = [0,0,0]
var wizardAmountMod = [0,0,0]
var runnerAmountMod = [0,0,0]

var radius = 1024
@onready var Aperture = $CanvasLayer/Sprite2D
@onready var tween = $Tween
var closing = false
var justEnterred = true

func _ready():
	enemyTemplates.append(load("res://Grunt.tscn"))
	enemyTemplates.append(load("res://Wizard.tscn"))
	enemyTemplates.append(load("res://LuisTheBoss.tscn"))
	shardEmitter = load("res://ShardEmitter.tscn")
	EthericType.grab_focus()
	for node in get_tree().get_nodes_in_group("mainMenu"):
		node.connect("buttonSelected", Callable(self, "on_menuSelected"))
	
	powerWords[0].enemyHolder = enemyHolder
	for pw in powerWords:
		pw.gameMaster = self
		pw.tween = tween
		pw.shardEmitter = createEmitter(pw.icon.texture)
	playerSharder = createEmitter(WordManager.playerTextures[health])
	
	tween.interpolate_property(self,"radius",0,1024,1,Tween.TRANS_LINEAR,Tween.EASE_IN_OUT)
	tween.start()

func _on_Tween_tween_completed(object, _key):
	if object == self:
		if closing: get_tree().change_scene_to_file("res://TitleScene.tscn")
		else: spawnEnemies()

func _process(_delta):
	information.text = "Wave %s\nScore: %s" % [wave, score]
	menuHolder.position.x = 512 - (menuHolder.size.x / 2)
	menuHolder.position.y = 300 - (menuHolder.size.y / 2)
	upgradePanel.position.x = 512 - (upgradePanel.size.x / 2)
	upgradePanel.position.y = 300 - (upgradePanel.size.y / 2)
	
	player.texture = WordManager.playerTextures[health]
	
	Aperture.material.set("shader_param/r",radius)

func _on_EthericType_text_entered(new_text):
#	print(new_text.to_upper())
	EthericType.text = ""
	
	for node in get_tree().get_nodes_in_group("validTargets"):
		if node.word.to_lower() == new_text.to_lower():
			node.damageCal()

func resetGame():
	player.visible = true
	for chld in enemyHolder.get_children():
		chld.queue_free()
	menuHolder.visible = false
	wave = 0
	score = 0
	health = 1
	gruntSpeedMod = [1,1,1]
	wizardSpeedMod = [1,1,1]
	runnerSpeedMod = [1,1,1]
	gruntAmountMod = [0,0,0]
	wizardAmountMod = [0,0,0]
	runnerAmountMod = [0,0,0]
	powerWords[0].amount = 1
	powerWords[1].amount = 0
	powerWords[2].amount = 0
	spawnEnemies()

func spawnEnemies():
	var posCache = WordManager.spawnPos.duplicate()
	var enemySpawns = []
	#GRUNTS
	for g0 in waves[wave][0][0] + gruntAmountMod[0]:
		var newGrunt = enemyTemplates[0].instantiate()
		newGrunt.speed = 64 * gruntSpeedMod[0]
		newGrunt.newTexture = WordManager.enemyTextures[0][0]
		newGrunt.animatedSprite = WordManager.enemyAnimateSprites[0][0]
		newGrunt.value = 25
		enemySpawns.append(newGrunt)
	for g1 in waves[wave][0][1] + gruntAmountMod[1]:
		var newGrunt = enemyTemplates[0].instantiate()
		newGrunt.speed = 64 * gruntSpeedMod[1]
		newGrunt.newTexture = WordManager.enemyTextures[0][1]
		newGrunt.animatedSprite = WordManager.enemyAnimateSprites[0][1]
		newGrunt.value = 75
		newGrunt.maxDamage = 2
		enemySpawns.append(newGrunt)
	for g2 in waves[wave][0][2] + gruntAmountMod[2]:
		var newGrunt = enemyTemplates[0].instantiate()
		newGrunt.speed = 64 * gruntSpeedMod[2]
		newGrunt.newTexture = WordManager.enemyTextures[0][2]
		newGrunt.animatedSprite = WordManager.enemyAnimateSprites[0][2]
		newGrunt.value = 125
		newGrunt.rank = 1
		enemySpawns.append(newGrunt)
	
	#WIZARDS
	for w0 in waves[wave][1][0] + wizardAmountMod[0]:
		var newWizard = enemyTemplates[1].instantiate()
		newWizard.speed = 64 * wizardSpeedMod[0]
		newWizard.newTexture = WordManager.enemyTextures[1][0]
		newWizard.animatedSprite = WordManager.enemyAnimateSprites[1][0]
		newWizard.value = 50
		enemySpawns.append(newWizard)
	for w1 in waves[wave][1][1] + wizardAmountMod[1]:
		var newWizard = enemyTemplates[1].instantiate()
		newWizard.speed = 64 * wizardSpeedMod[1]
		newWizard.newTexture = WordManager.enemyTextures[1][1]
		newWizard.animatedSprite = WordManager.enemyAnimateSprites[1][2]
		newWizard.value = 100
		newWizard.rank = 1
		enemySpawns.append(newWizard)
	for w2 in waves[wave][1][2] + wizardAmountMod[2]:
		var newWizard = enemyTemplates[1].instantiate()
		newWizard.speed = 64 * wizardSpeedMod[2]
		newWizard.newTexture = WordManager.enemyTextures[1][2]
		newWizard.animatedSprite = WordManager.enemyAnimateSprites[1][2]
		newWizard.value = 150
		newWizard.rank = 2
		enemySpawns.append(newWizard)
	
	#RUNNERS
	for r0 in waves[wave][2][0] + runnerAmountMod[0]:
		var newRunner = enemyTemplates[0].instantiate()
		newRunner.speed = 128 * runnerSpeedMod[0]
		newRunner.newTexture = WordManager.enemyTextures[2][0]
		newRunner.animatedSprite = WordManager.enemyAnimateSprites[2][0]
		enemySpawns.append(newRunner)
	for r1 in waves[wave][2][1] + runnerAmountMod[0]:
		var newRunner = enemyTemplates[0].instantiate()
		newRunner.speed = 128 * runnerSpeedMod[1]
		newRunner.newTexture = WordManager.enemyTextures[2][1]
		newRunner.animatedSprite = WordManager.enemyAnimateSprites[2][1]
		newRunner.rank = 3
		enemySpawns.append(newRunner)
	for r2 in waves[wave][2][2] + runnerAmountMod[0]:
		var newRunner = enemyTemplates[1].instantiate()
		newRunner.speed = 128  * runnerSpeedMod[2]
		newRunner.newTexture = WordManager.enemyTextures[2][2]
		newRunner.animatedSprite = WordManager.enemyAnimateSprites[2][2]
		enemySpawns.append(newRunner)
	
	#BOSSES
	for b1 in waves[wave][3][0]:
		var newBoss = enemyTemplates[2].instantiate()
		newBoss.gameMaster = self
		enemyHolder.add_child(newBoss)
		newBoss.position = Vector2(1024,180)
	
	posCache.resize(enemySpawns.size() + 5)
	posCache.shuffle()
	enemySpawns.shuffle()
	for n in enemySpawns.size():
		enemyHolder.add_child(enemySpawns[n])
		enemySpawns[n].position = posCache[n]
		enemySpawns[n].connect("reachedEnd", Callable(self, "_on_reachedEnd"))
		enemySpawns[n].connect("hit", Callable(self, "registerHit"))
		enemySpawns[n].shardEmitter = createEmitter(enemySpawns[n].newTexture)
		
	enemyHolder.active = true

func createEmitter(newTexture):
	var newEmitter = shardEmitter.instantiate()
	newEmitter.texture = newTexture
	add_child(newEmitter)
	newEmitter.position = Vector2(0,-300)
	return newEmitter

func _on_Enemies_waveCleared():
	wave += 1
	if wave < waves.size():
		openUpgradesPanel()
	else:
		showMenu()
		$CanvasLayer/MainMenu/VBoxContainer/Label.text = "Congratulations, you've survived all the waves."

func _on_reachedEnd():
	health -= 1
	playerSharder.position = player.position
	playerSharder.shatter()
	
	playerSharder = createEmitter(WordManager.playerTextures[health])
	
	if health < 1:
		showMenu()
		player.visible = false
		for enem in get_tree().get_nodes_in_group("ENEMIES"):
			if enem.position.x < 265:
				enem.queue_free()

func showMenu():
	menuHolder.visible = true
	enemyHolder.active = false
	for node in get_tree().get_nodes_in_group("mainMenu"):
		node.add_to_group("validTargets")

func registerHit(value : float):
	score += value

func openUpgradesPanel():
	for node in get_tree().get_nodes_in_group("UPGRADES"):
		node.prepareWord()
		var cointoss = randi() % 2
		if cointoss == 0:
			node.positive = getUpgrade(true)
			node.negative = getUpgrade(false)
		else:
			node.positive[0] = "SCORE"
			var newNumber = 1 + randi() % 5
			node.positive[1] = newNumber * 100
			node.positive[2] = WordManager.icons["SCORE"]
			node.negative = [null,null]
		node.updateText()
		node.add_to_group("validTargets")
	upgradePanel.visible = true

var amountUpgrades = ["SHIELD","BASH","BLAST","DECIMATE"]
var enemyUpgrades = ["GRUNT0","GRUNT1","GRUNT2","WIZARD0","WIZARD1","WIZARD2","RUNNER0","RUNNER1","RUNNER2"]

func getUpgrade(polarity : bool):
	if polarity:
		var parapolarity = randi() % 2
		if bool(parapolarity):
			var newUpgrade = [null,null,null]
			var newUpgrades = amountUpgrades.duplicate()
			if health >= 3: newUpgrades.erase("SHIELD")
			var newNumber = randi() % newUpgrades.size()
			newUpgrade[0] = newUpgrades[newNumber]
			newUpgrade[1] = 1
			newUpgrade[2] = WordManager.icons[newUpgrades[newNumber]]
			return newUpgrade
		else: return enemyUpgrade(true)
	else: return enemyUpgrade(false)

func enemyUpgrade(polarity : bool):
	var newUpgrade = [null, null, null]
	var newNumber = randi() % enemyUpgrades.size()
	var parapolarity = randi() % 2
	if bool(parapolarity):
		newUpgrade[0] = enemyUpgrades[newNumber] + "_AMOUNT"
		if polarity: newUpgrade[1] = -1
		else: newUpgrade[1] = 1
	else:
		newUpgrade[0] = enemyUpgrades[newNumber] + "_SPEED"
		if polarity: newUpgrade[1] = -0.1
		else: newUpgrade[1] = 0.1
	newUpgrade[2] = WordManager.icons[enemyUpgrades[newNumber]]
	return newUpgrade

func on_upgradeSelected(positive, negative):
	applyUpgrade(positive)
	applyUpgrade(negative)
	upgradePanel.visible = false
	for node in get_tree().get_nodes_in_group("UPGRADES"):
		node.remove_from_group("validTargets")
	spawnEnemies()

func applyUpgrade(upgrade : Array):
	if upgrade.has(null):
		return
	var newString = upgrade[0].split("_")
	match newString[0]:
		"SCORE": score += upgrade[1]
		"SHIELD": health += upgrade[1]
		"BASH": powerWords[0].amount += upgrade[1]
		"BLAST": powerWords[1].amount += upgrade[1]
		"DECIMATE": powerWords[2].amount += upgrade[1]
		"GRUNT0": 
			if newString[1] == "AMOUNT": gruntSpeedMod[0] += upgrade[1]
			else: gruntSpeedMod[0] += upgrade[1]
		"GRUNT1": 
			if newString[1] == "AMOUNT": gruntAmountMod[0] += upgrade[1]
			else: gruntSpeedMod[1] += upgrade[1]
		"GRUNT2": 
			if newString[1] == "AMOUNT": gruntAmountMod[0] += upgrade[1]
			else: gruntSpeedMod[2] += upgrade[1]
		"WIZARD0": 
			if newString[1] == "AMOUNT": wizardAmountMod[0] += upgrade[1]
			else: wizardSpeedMod[0] += upgrade[1]
		"WIZARD1":
			if newString[1] == "AMOUNT": wizardAmountMod[0] += upgrade[1]
			else: wizardSpeedMod[1] += upgrade[1]
		"WIZARD2": 
			if newString[1] == "AMOUNT": wizardAmountMod[0] += upgrade[1]
			else: wizardSpeedMod[2] += upgrade[1]
		"RUNNER0": 
			if newString[1] == "AMOUNT": runnerAmountMod[0] += upgrade[1]
			else: runnerSpeedMod[0] += upgrade[1]
		"RUNNER1":
			if newString[1] == "AMOUNT": runnerAmountMod[0] += upgrade[1]
			else: runnerSpeedMod[1] += upgrade[1]
		"RUNNER2":
			if newString[1] == "AMOUNT": runnerAmountMod[0] += upgrade[1]
			else: runnerSpeedMod[2] += upgrade[1]

func _on_menuButton_buttonSelected(type):
	match type:
		"retry": resetGame()
		"title":
			closing = true
			tween.interpolate_property(self,"radius",1024,0,1,Tween.TRANS_LINEAR,Tween.EASE_IN_OUT)
			tween.start()
