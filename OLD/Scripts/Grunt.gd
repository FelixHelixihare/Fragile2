extends CharacterBody2D

var endPos = 254
var speed = 64.0
signal reachedEnd

var value = 25
signal hit

@export var rank = 0 # (int, "Grunt", "Elite","Juggernaut","Runner")

var word
var color = Color.BLACK
@onready var wordHolder = $Label
@onready var enemyHolder = get_parent()
var animatedSprite
var newTexture
var shardEmitter

var maxDamage = 1
var damage = 0
@export var moving = true

func _ready():
	match rank:
		0: word = WordManager.get_word(0)
		1: word = WordManager.get_word(1)
		2: word = WordManager.get_word(2)
		3: word = WordManager.generate_gibberish(3)
	wordHolder.modulate = color
	wordHolder.text = word.to_upper()
	
	var newSprite = animatedSprite.instantiate()
	newSprite.speed_scale = (speed / 64)
	add_child(newSprite)
	
	var newTheme = Theme.new()
	newTheme.set_color("font_color","Label",color)

func _physics_process(delta):
	if !enemyHolder.bashed && enemyHolder.active && moving:
		var newMotion = Vector2(-speed * delta, 0)
		move_and_collide(newMotion)
	
	if position.x < endPos:
		emit_signal("reachedEnd")
		queue_free()

func damageCal():
	damage += 1
	moving = false
	$Timer.start()
	
	match rank:
		0: word = WordManager.get_word(0)
		1: word = WordManager.get_word(1)
		2: word = WordManager.get_word(2)
		3: word = WordManager.generate_gibberish(3)
	wordHolder.text = word.to_upper()
	emit_signal("hit", value)
	
	if damage >= maxDamage:
		$Timer.stop()
		shardEmitter.position = position
		shardEmitter.shatter()
		queue_free()

func _on_Timer_timeout():
	moving = true
