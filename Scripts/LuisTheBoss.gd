extends Node2D

@export var word = ""
@export var wordType = "word"

var HP = 5
var damage = 0
@export var value = 1000

@onready var bashTimer = $BashRecover
@onready var fireballTimer = $FireballTimer
@onready var wordHolder = $WordHolder
@onready var tween = get_tree().create_tween().bind_node(self)

signal death
signal reachedEnd

var oldWaves = [
	[["grunt",8,{"speed":64}],
	 ["grunt",4,{"speed":96}],
	 ["wizard",2,{"speed":64,"longitude":64}]],
	[["wizard",6,{"speed":64,"longitude":64}],
	 ["grunt",4,{"speed":96}]],
	[["grunt",5,{"speed":64,"amplitude":64}],
	 ["grunt",5,{"speed":64,"amplitude":64,"isInverted":true}],
	 ["grunt",5,{"speed":96}]],
	[["grunt",8,{"speed":64,"amplitude":64,"longitude":64,"wordType":"gibberish","wordDifficulty":3}],
	 ["wizard",4,{"speed":64,"longitude":64}]],
	[["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8}],
	 ["grunt",4,{"speed":64,"crawlerRatio":0.8}],
	 ["wizard",5,{"speed":64,"longitude":64}]]
]

var waves = [
	[["grunt",10,{"speed":64}],
	 ["grunt",6,{"speed":64,"HP":2}],
	 ["grunt",4,{"speed":64,"amplitude":64}],
	 ["grunt",4,{"speed":64,"amplitude":64,"isInverted":true}],
	 ["wizard",2,{"speed":64,"longitude":64}]],
	[["wizard",8,{"speed":64,"longitude":64}],
	 ["grunt",16,{"speed":128,"wordType":"gibberish","wordDifficulty":1}]],
	[["grunt",8,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8}],
	 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8}],
	 ["grunt",6,{"speed":64}]],
	[["grunt",18,{"speed":128,"wordType":"gibberish","wordDifficulty":1}],
	 ["grunt",6,{"speed":96,"amplitude":64,"Yfrequency":1.5}]],
	[["grunt",6,{"speed":64,"HP":2}],
	 ["grunt",6,{"speed":64,"HP":2,"amplitude":64}],
	 ["grunt",6,{"speed":64,"HP":2,"amplitude":64,"isInverted":true}],
	 ["wizard",2,{"speed":64,"longitude":64}]]
]

var fireballs = [["grunt",6,{"speed" : 96, "textColor" : Color.ORANGE}]]

func startMarch():
	position = Vector2(1536,400)
	tween.tween_property(self,"position", Vector2(960,400), 3).set_trans(Tween.TRANS_QUAD)
	
	prepareWord()
	tween.play()
	summonMinions()

func prepareWord():
	word = WordManager.get_word(2)
	wordHolder.text = word.to_upper()

func hit():
	damage += 1
	prepareWord()
	if damage >= HP:
		cueDeath()
		return
	
	summonMinions()

func summonMinions():
	var newNumber = randi() % waves.size()
	get_parent().produceWave(waves[newNumber],5)

func cueDeath():
	queue_free()

func _on_fireball_timer_timeout():
	get_parent().produceWave(fireballs,5)
