extends Node2D

var endPos = 254
var speed = 64.0
var animSpeed = 1
signal reachedEnd
@export var rank = 0 # (int, "Novice", "Mage", "Master")

var value = 25
signal hit

var word
var firstword
var otherword
var color
var defaultC = Color.BLACK
var otherC = Color.YELLOW
var wordstate = false
@onready var wordHolder = $Label
@onready var enemyHolder = get_parent()
var newTexture
var animatedSprite
var shardEmitter

var maxDamage = 1
var damage = 0
var duration = 3
var moving = true

func _ready():
	$Timer.wait_time = duration
	$Timer.start()
	match rank:
		0:
			firstword = WordManager.get_word(0)
			otherword = WordManager.get_word(0)
		1:
			firstword = WordManager.get_word(0)
			otherword = WordManager.get_word(1)
		2:
			firstword = WordManager.get_word(1)
			otherword = WordManager.get_word(1)
	word = firstword
	wordHolder.text = word.to_upper()
	
	var newSprite = animatedSprite.instantiate()
	newSprite.speed_scale = (speed / 64)
	animatedSprite = newSprite
	add_child(newSprite)
	
	var newTheme = Theme.new()
	newTheme.set_color("font_color","Label",defaultC)
	wordHolder.theme = newTheme

func _physics_process(delta):
	if !enemyHolder.bashed && enemyHolder.active && moving:
		position.x -= speed * delta
	
	if position.x < endPos:
		emit_signal("reachedEnd")
		queue_free()

func damageCal():
	damage += 1
	match rank:
		0:
			firstword = WordManager.get_word(0)
			otherword = WordManager.get_word(0)
		1:
			firstword = WordManager.get_word(0)
			otherword = WordManager.get_word(1)
		2:
			firstword = WordManager.get_word(1)
			otherword = WordManager.get_word(1)
	wordstate = false
	color = defaultC
	wordHolder.theme.set_color("font_color","Label",color)
	wordHolder.text = word.to_upper()
	emit_signal("hit", value)
	
	if damage >= maxDamage:
		moving = false
		shardEmitter.position = position
		shardEmitter.shatter()
		queue_free()

func _on_Timer_timeout():
	if wordstate:
		color = defaultC
		word = firstword
		wordstate = false
		animatedSprite.animation = "walkingA"
	else:
		color = otherC
		word = otherword
		wordstate = true
		animatedSprite.animation = "walkingB"
	wordHolder.theme.set_color("font_color","Label",color)
	wordHolder.text = word.to_upper()

func _on_ShardEmitter_faded():
	queue_free()
