extends VBoxContainer

var word
@export var amount = 0
@onready var information = $Label
@onready var icon = $TextureRect
var gameMaster
var shardEmitter
var tween

func _ready():
	word = WordManager.get_word(1)

func _process(_delta):
	var formatString
	if amount > 0: formatString = word.to_upper()
	else: formatString = "???"
	
	information.text = "Decimate (%s)\n%s" % [amount, formatString]

func damageCal():
	if amount > 0:
		amount -= 1
		for node in get_tree().get_nodes_in_group("ENEMIES"):
			if node.position.x < 1000:
				node.damageCal()
				node.damage += 2
		shardEmitter.position.x = position.x + icon.position.x + (icon.size.x / 2) + get_parent().position.x
		shardEmitter.position.y = position.y + icon.position.y + (icon.size.y / 2) + get_parent().position.y
		icon.modulate.a = 0
		shardEmitter.shatter()
		tween.interpolate_property(icon,"modulate",Color(1.0,1.0,1.0,0.0),Color(1.0,1.0,1.0,1.0),2,Tween.TRANS_LINEAR,Tween.EASE_IN_OUT)
		tween.start()
		shardEmitter = gameMaster.createEmitter(icon.texture)
	word = WordManager.get_word(0)
