extends Node

var shortWords = []
var longWords = []
var bossWords = []
const alphabet = ["a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z"]
const letterGroups = {
	"topLeft" : ["q","w","e","r","t"],
	"middleLeft" : ["a","s","d","f","g"],
	"bottomLeft" : ["z","x","c","v","b"],
	"simpleTopLeft" : ["q","w","e","r"],
	"simpleMiddleLeft" : ["a","s","d","f"],
	"simpleBottomLeft" : ["z","x","c","v"],
	"topRight" : ["y","u","i","o","p"],
	"middleRight" : ["h","j","k","l",";"],
	"bottomRight" : ["n","m",",",".","/"],
	"simpleTopRight" : ["u","i","o","p"],
	"simpleMiddleRight" : ["j","k","l",";"],
	"simpleBottomRight" : ["m",",",".","/"],
	"lettersMiddleRight" : ["h","j","k","l"],
	"lettersBottomRight" : ["n","m"],
	"simpleLettersMiddleRight" : ["j","k","l"],
	"simpleLettersBottomRight" : ["m"],
}
const digits = ["0","1","2","3","4","5","6","7","8","9",]

var spawnPos = []
var paused = false
var inGame = false

func _ready():
	randomize()
	load_words()
	for n in 1000:
		populatePossibleSpawns(n)

func populatePossibleSpawns(testNumber : int):
	var newVector = Vector2()
	@warning_ignore("integer_division")
	newVector.x = (2 * testNumber / 5) * 215 + 1200
	newVector.y = (2 * testNumber % 5) * 60 + 180
	spawnPos.append(newVector)

func load_words():
	if !FileAccess.file_exists("res://words_alpha.txt"):
		print("MISSING WORD LIST")
		return#MISSING WORD LIST
	var newFile = FileAccess.open("res://words_alpha.txt", FileAccess.READ)
	
	var longestWord = 0
	while not newFile.eof_reached():
		var newLine = newFile.get_line()
		
		if newLine == "pause": continue
		if newLine == "unpause": continue
		
		if !(newLine is String):
			continue
		if newLine.length() > longestWord:
			longestWord = newLine.length()
		if newLine.length() > 2 && newLine.length() < 5:
			shortWords.append(newLine)
		elif newLine.length() > 4 && newLine.length() < 10:
			longWords.append(newLine)
		else:
			bossWords.append(newLine)
	print(longestWord)
	newFile.close()
	

func get_word(mode : int):
	match mode:
		0: return shortWords[randi() % shortWords.size()]
		1: return longWords[randi() % longWords.size()]
		_: return bossWords[randi() % bossWords.size()]

func generate_gibberish(length : int):
	var newGibberish = ""
	for n in length:
		newGibberish += alphabet[randi() % alphabet.size()]
	return newGibberish

func generate_specificGibberish(length : int, tags : Array):
	var newLetterGroup = []
	var newArray = letterGroups.keys()
	var newGibberish = ""
	
	for n in tags:
		if newArray.has(n): newLetterGroup.append_array(letterGroups[n])
	
	for n in length:
		newGibberish += newLetterGroup[randi() % newLetterGroup.size()]
	return newGibberish

#MODEL MANAGER
@onready var models = {
	"default" = load("res://Scenes/GruntModel.tscn"),
	"gruntRegular" = load("res://Scenes/GruntModel.tscn"),
	"gruntLightbearerLH" = load("res://Scenes/GruntLightbearerLeftHandedModel.tscn"),
	"gruntLightbearerRH" = load("res://Scenes/GruntLightbearerRightHandedModel.tscn"),
	"wizardRegular" = load("res://Scenes/WizardModel.tscn")
}

#POWERS MANAGER
@onready var Powers = {
	"Bash" : {
		"word" : "Bash",
		"effect" : "Bash",
		"passive" : false,
		"cooldown" : 10,
		"unlocked" : true,
		"frontTexture" : load("res://Graphics/Powers/Power-Bash.png"),
		"backTexture"  : load("res://Graphics/Powers/Power-Bash-Cooldown.png")
	},
	"Sweep" : {
		"word" : "Sweep",
		"effect" : "Sweep",
		"passive" : false,
		"cooldown" : 10,
		"frontTexture" : load("res://Graphics/Powers/Power-Sweep.png"),
		"backTexture"  : load("res://Graphics/Powers/Power-Sweep-Cooldown.png")
	},
	"Blast" : {
		"word" : "Blast",
		"effect" : "Blast",
		"passive" : false,
		"cooldown" : 10,
		"frontTexture" : load("res://Graphics/Powers/Power-Blast.png"),
		"backTexture"  : load("res://Graphics/Powers/Power-Blast-Cooldown.png")
	},
	"Burst" : {
		"word" : "Burst",
		"effect" : "Burst",
		"passive" : false,
		"cooldown" : 10,
		"frontTexture" : load("res://Graphics/Powers/Power-Burst.png"),
		"backTexture"  : load("res://Graphics/Powers/Power-Burst-Cooldown.png")
	},
	"Sludge" : {
		"word" : "Sludge",
		"effect" : "Sludge",
		"passive" : false,
		"cooldown" : 10,
		"frontTexture" : load("res://Graphics/Powers/Power-Sludge.png"),
		"backTexture"  : load("res://Graphics/Powers/Power-Sludge-Cooldown.png")
	},
	"Flash" : {
		"word" : "Flash",
		"effect" : "Flash",
		"passive" : false,
		"cooldown" : 10,
		"frontTexture" : load("res://Graphics/Powers/Power-Flash.png"),
		"backTexture"  : load("res://Graphics/Powers/Power-Flash-Cooldown.png")
	},
}
