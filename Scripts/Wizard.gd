extends "res://Scripts/Grunt.gd"

var wordstate = true
@export var duration = 3.0
@export var otherword = ""
@export var otherTextColor = Color.YELLOW
@export var otherDuration = 3.0
@export var otherType = "word"
@export var otherDifficulty = 0
@export var otherTags = []
@onready var durationTimer = $Duration

var clawAnimator

var swapped = false

func customReady():
	clawAnimator = $Model/AnimationPlayer2
	durationTimer.wait_time = duration
	durationTimer.start()

#func startMarch():
#	prepareWords()
#	origPos = position
#	bashTimer.wait_time = bashRecover
#	durationTimer.wait_time = duration
#	durationTimer.start()
#
#	animator.play("walk")
#
#	prepared = true
##	print("OKAY OKAY!")

func prepareWords():
	match wordType:
		"word" : word = WordManager.get_word(wordDifficulty)
		"specialGibb" :
			if wordDifficulty < 1: wordDifficulty = 1
			word = WordManager.generate_specificGibberish(wordDifficulty,wordTags)
		_:
			if wordDifficulty < 1: wordDifficulty = 1
			word = WordManager.generate_gibberish(wordDifficulty)
	
	match otherType:
		"word" : otherword = WordManager.get_word(otherDifficulty)
		"specialGibb" :
			if otherDifficulty < 1: otherDifficulty = 1
			otherword = WordManager.generate_specificGibberish(otherDifficulty,otherTags)
		_:
			if otherDifficulty < 1: otherDifficulty = 1
			otherword = WordManager.generate_gibberish(otherDifficulty)
	
	if swapped:
		var tempVar = textColor
		textColor = otherTextColor
		otherTextColor = tempVar
		swapped = false
		clawAnimator.play_backwards("openClaws")
	
	wordHolder.text = word.to_upper()

func swapWords():
	var tempData = [word,textColor,duration]
	word = otherword
	textColor = otherTextColor
	duration = otherDuration
	otherword = tempData[0]
	otherTextColor = tempData[1]
	otherDuration = tempData[2]
	
	wordHolder.text = word.to_upper()
	wordHolder.add_theme_color_override("font_color",textColor)
	durationTimer.wait_time = duration
	
	if swapped: swapped = false
	else: swapped = true
	
	durationTimer.start()

func _on_Duration_timeout():
	swapWords()
