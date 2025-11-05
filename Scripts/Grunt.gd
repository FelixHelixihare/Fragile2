extends CharacterBody2D

@export var endPos = 254
const endScreen = 1024
@export var speed = 64.0
@export var amplitude = 0.0
@export var longitude = 0.0
@export var Yfrequency = 1.0
@export var Xfrequency = 1.0
@export var isInverted = false
var cycle = 0
var origPos
signal reachedEnd

@export var word = ""
@export var textColor = Color.WHITE
@export var wordType = "word"
@export var wordDifficulty = 0
@export var wordTags = []

@onready var wordHolder = $WordHolder
@onready var bashTimer = $BashRecover
@onready var tween = get_tree().create_tween().bind_node(self)

@export var HP = 1
var damage = 0
@export var value = 100
signal death

var bashed = false
@export var bashRecover = 3.0

@export_range(0.0,1.0) var crawlerRatio = 0.0
@export var crawlerSpeedRatio = 1.0
var crawlDist = 0
var isCrawling = false

@export var effect = "Effect"
var prepared = false

@export var model = "gruntRegular"
var animator

var processing = true

func _ready():
	tween.stop()
	tween.set_parallel(true)
	
	var newModel
	if WordManager.models.has(model): newModel = WordManager.models[model].instantiate()
	else: newModel = WordManager.models["default"].instantiate()
	self.add_child(newModel)
	animator = $Model/AnimationPlayer
	animator.animation_started.connect(_on_animation_player_animation_started)

func customReady():
	pass

func startMarch():
	prepareWords()
	origPos = position
	bashTimer.wait_time = bashRecover
	wordHolder.add_theme_color_override("font_color",textColor)
	customReady()
	
	animator.play("walk")
	
	prepared = true
	if crawlerRatio > 0.0:
		crawlDist = (endScreen - endPos) * crawlerRatio
		isCrawling = true
		hideWord()
	
	processing = false
#	print("ROGER ROGER!")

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

func showWord(): wordHolder.visible = true
func hideWord(): wordHolder.visible = false

func hit():
	damage += 1
	if damage >= HP:
		emit_signal("death", value)
		if effect in self: self.call(effect)
		cueDeath()
	
	prepareWords()
	bash()

func bash():
	bashed = true
	cycle = 0
	animator.play("bashed")
	bashTimer.start()


func _on_BashRecover_timeout():
	animator.play("bashRecover")
	animator.queue("walk")
	

func _on_animation_player_animation_started(anim_name): if anim_name == "walk": bashed = false

func cueDeath():
	queue_free()

func on_reachedEnd():
	emit_signal("reachedEnd")
	cueDeath()

func _physics_process(delta):
	if WordManager.paused: return
	if processing: return
	
	if position.x < 1200 && !is_in_group("PowerVisible"):
		self.add_to_group("PowerVisible")
	
	if bashed:
		if bashTimer.is_stopped(): bashTimer.start()
		return
	
#	var newVelocity = Vector2()
	if prepared:
		var inversion = 1
		if isInverted: inversion = -1
		
		cycle += delta * crawlerSpeedRatio
		velocity.x = -speed + (cos(cycle * Xfrequency) * longitude)
		velocity.y = sin(cycle * Yfrequency) * amplitude * inversion
#		position.x = ((cos(cycle * Xfrequency) * longitude) - (speed * cycle)) + origPos.x
#		position.y = ((sin(cycle * Yfrequency) * amplitude) * inversion) + origPos.y
#
	if isCrawling:
		if position.x < endPos + crawlDist:
			crawlerRatio = 0.0
			crawlerSpeedRatio = 1.0
			isCrawling = false
			showWord()
	
	if position.x <= endPos:
		on_reachedEnd()
	
	move_and_collide(velocity * delta)
	
	trigger()

func trigger():
	pass
