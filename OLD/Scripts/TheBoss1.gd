extends Node2D

var animEnd = Vector2(-200,0)
#signal reachedEnd

var value = 1000
signal hit

var word
var color = Color.BLACK
var gameMaster
@onready var wordHolder = $Node2D/Label
@onready var visibles = $Node2D
@onready var tween = $Tween
@onready var bossHolder = get_parent()

var maxDamage = 5
var damage = 0
var fireballs = 3
var fireballSpeed = 96
@onready var fireballTexture = load("res://Monstra-Fragilis/Fireball.png")
@onready var gruntTemp = load("res://Grunt.tscn")
@onready var fireballAnimated = load("res://Fireball.tscn")
@onready var newTexture = load("res://Monstra-Fragilis/Luis-0.png")
var shardEmitter
@onready var emitterTemplate = load("res://ShardEmitter.tscn")

func _ready():
	word = WordManager.get_word(2)
	wordHolder.text = word.to_upper()
	var newEmitter = emitterTemplate.instantiate()
	newEmitter.texture = newTexture
	gameMaster.add_child(newEmitter)
	newEmitter.position = Vector2(0,-300)
	shardEmitter = newEmitter
	tween.interpolate_property(visibles,"position",Vector2(200,0),animEnd,3,Tween.TRANS_CUBIC,Tween.EASE_IN_OUT)
	tween.start()
	
	var newTheme = Theme.new()
	newTheme.set_color("font_color","Label",color)
	wordHolder.theme = newTheme

func damageCal():
	damage += 1
	word = WordManager.get_word(2)
	wordHolder.text = word.to_upper()
	emit_signal("hit", value)
	
	if damage >= maxDamage:
		shardEmitter.position = $Node2D/AnimatedSprite2D.position
		shardEmitter.shatter()
		queue_free()

func createFireballs(newNumber : int):
	var posCache = WordManager.spawnPos.duplicate()
	posCache.resize(fireballs + 5)
	
	var newFireballs = []
	for n in newNumber:
		var newFireball = gruntTemp.instantiate()
		newFireball.rank = 3
		newFireball.value = 10
		newFireball.speed = fireballSpeed
		newFireball.color = Color.ORANGE_RED
		newFireball.newTexture = fireballTexture
		newFireball.animatedSprite = fireballAnimated
		newFireballs.append(newFireball)
		
		var newEmitter = emitterTemplate.instantiate()
		newEmitter.texture = fireballTexture
		gameMaster.add_child(newEmitter)
		newFireball.shardEmitter = newEmitter
	
	posCache.shuffle()
	newFireballs.shuffle()
	for n in newFireballs.size():
		bossHolder.add_child(newFireballs[n])
		newFireballs[n].position = posCache[n]
		newFireballs[n].connect("reachedEnd", Callable(gameMaster, "_on_reachedEnd"))
		newFireballs[n].connect("hit", Callable(gameMaster, "registerHit"))

func _on_Timer_timeout():
	createFireballs(fireballs)

func _on_ShardEmitter_faded():
	queue_free()
