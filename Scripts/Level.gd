extends Node2D

@export var level = ""
@export var word = ""
@export var textColor = Color.WHITE
@export var isTechnical = false
@export var worldMovement = Vector2(0,600)

@onready var wordHolder = $WordHolder

var active = false
var secret = false

func updateInfo():
	var formatString = word.to_upper()
	if LevelManager.levelScores.has(level): formatString += "\nHI SCORE: " + str(LevelManager.levelScores[level])
	wordHolder.text = formatString
	wordHolder.add_theme_color_override("font_color",textColor)
	
	var metReqs
	if LevelManager.levelReqs.has(level): metReqs = LevelManager.checkLevelReqs(LevelManager.levelReqs[level])
	else: metReqs = true #MISSING REQS ERROR
	
	if metReqs:
		active = true
		if !secret: visible = true
	else:
		active = false
		visible = false

func hit():
	if active: return true
	print("PINGUS")
	return false
