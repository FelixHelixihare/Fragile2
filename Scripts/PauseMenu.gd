extends Control

@onready var pauseIcon = load("res://Graphics/pause.png")
@onready var unpauseIcon = load("res://Graphics/resume.png")
@onready var darkFilter = $ColorRect
@onready var iconHolder = $ICON

@onready var menuHolder = $MENU
@onready var pausedMenu = $MENU/PausedMenu
@onready var gameOverMenu = $MENU/GameOverMenu
@onready var levelCompleteMenu = $MENU/LevelCompleteMenu

var tween
signal tweenFinished

var pauseWords = ["PAUSE","RESUME","UNPAUSE"]
var words = ["RESTART","EXIT","RESUME","UNPAUSE","RETRY","REPLAY"]
@onready var master = self.get_parent().get_parent()

var endGame = false

func _ready():
#	var newWidth = ProjectSettings.get_setting("display/window/size/viewport_width")
	tween = create_tween().bind_node(self)
	tween.stop()

func hit(new_text : String):
	if pauseWords.has(new_text.to_upper()):
		pausedMenu.visible = true
		if get_tree().paused: closePause()
		else: openPause()
#		print("KABLANG!")
		executeTween()
		return true
	
#	if !WordManager.paused: return false
	if !words.has(new_text.to_upper()): return false
	
	match new_text.to_upper():
		"RESTART" : restartLevel()
		"REPLAY" : restartLevel()
		"RETRY" : restartLevel()
		"EXIT" : master.exitLevel()
	
	closePause()
	executeTween()
	
	return true

func restartLevel():
	endGame = false
	master.restartLevel()

func closePause():
	iconHolder.texture = pauseIcon
	if tween:
		tween.kill()
		tween = create_tween().bind_node(self)
		tween.set_parallel(true)
		tween.stop()
	
	if !endGame: get_tree().paused = false
#	darkFilter.visible = false
	tween.tween_property(darkFilter,"color",Color(0,0,0,0),0.5)
	tween.tween_property(menuHolder,"position",Vector2(0,600),0.5).set_trans(Tween.TRANS_QUAD)

func openPause():
	iconHolder.texture = unpauseIcon
	if tween:
		tween.kill()
		tween = create_tween().bind_node(self)
		tween.set_parallel(true)
		tween.stop()
	
	get_tree().paused = true
#	WordManager.paused = true
#	darkFilter.visible = false
	tween.tween_property(darkFilter,"color",Color(0,0,0,0.5),0.5)
	tween.tween_property(menuHolder,"position",Vector2(0,0),0.5).set_trans(Tween.TRANS_QUAD)

func executeTween():
	tween.play()
	await tween.finished
	if !get_tree().paused:
		pausedMenu.visible = false
		gameOverMenu.visible = false
		levelCompleteMenu.visible = false
		endGame = false
	emit_signal("tweenFinished")

func _on_new_game_player_death():
	endGame = true
	gameOverMenu.visible = true
	openPause()
	tween.play()

func _on_new_game_level_complete():
	endGame = true
	levelCompleteMenu.visible = true
	openPause()
	tween.play()
