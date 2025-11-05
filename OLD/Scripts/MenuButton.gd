extends Node

@export var word = "play"
@export var consistent = false
@export var type = "menu"
@export var information: NodePath = null
signal buttonSelected

func _ready():
	if information != null: information = get_node(information)
	if !consistent:
		word = WordManager.get_word(0)

func _process(_delta):
	if information != null:
		var formatString = ""
		match type:
			"retry": formatString = "Retry?\n"
			"title": formatString = "To Title\n"
		if !consistent: information.text = "%s%s" % [formatString,word.to_upper()]
		else: information.text = "%s%s" % [formatString,word]

func damageCal():
	emit_signal("buttonSelected",type)
	if !consistent:
		word = WordManager.get_word(0)
