extends Node2D

@export var amplitude = 0.0
@export var longitude = 0.0
@export var Yfrequency = 1.0
@export var Xfrequency = 1.0
@export var isInverted = false
var cycle = 0
var barycenter

@export var word = ""
@export var textColor = Color.WHITE
@export var wordType = "word"
@export var wordDifficulty = 0
@export var wordTags = []

@export var isDynamic = false
@export var isShrinking = false
@export var duration = 10.0
@export var maxScale = 10.0
@export var minScale = 1.0
@export var crawlerScale = 5.0
@export var scaleAmplitude = 1.0
@export var scaleFrequency = 1.0
var tween
var scaleCycle

@onready var wordHolder = $WordHolder
@onready var lightSource = $Light3D

func _ready():
	barycenter = position
	lightSource.scale = Vector2(maxScale,maxScale)
	scaleCycle = duration
	
	tween = create_tween().bind_node(self)
	tween.stop()
	prepareWords()
	
	if isDynamic:
		wordHolder.visible = true
		add_to_group("validTargets")

func hit():
	if tween:
		tween.kill()
		tween = create_tween().bind_node(self)
		tween.stop()
	isShrinking = false
	prepareWords()
	tween.tween_property(self,"scaleCycle",duration,0.5)
	tween.play()
	await tween.finished
	isShrinking = true

func prepareWords():
	match wordType:
		"word" : word = WordManager.get_word(wordDifficulty)
		"specialGibb" :
			if wordDifficulty < 1: wordDifficulty = 1
			word = WordManager.generate_specificGibberish(wordDifficulty,wordTags)
		_:
			if wordDifficulty < 1: wordDifficulty = 1
			word = WordManager.generate_gibberish(wordDifficulty)
	
	wordHolder.text = word.to_upper()

func _physics_process(delta):
	if WordManager.paused: return
	var inversion = 1
	if isInverted: inversion = -1
	
	cycle += delta
	position.x = ((cos(cycle * Xfrequency) * longitude)) + barycenter.x
	position.y = ((sin(cycle * Yfrequency) * amplitude) * inversion) + barycenter.y
	
	var newScale = maxScale - minScale
	if isShrinking:
		if scaleCycle <= 0: scaleCycle = 0
		else: scaleCycle -= delta
	newScale = (newScale * (scaleCycle / duration) + minScale)
	if newScale > crawlerScale: wordHolder.visible = false
	else: wordHolder.visible = true
	
	newScale += scaleAmplitude * sin(cycle * scaleFrequency)
	lightSource.scale = Vector2(newScale,newScale)
