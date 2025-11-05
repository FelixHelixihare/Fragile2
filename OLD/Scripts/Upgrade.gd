extends VBoxContainer

var word
@onready var information = $Label
signal upgradeSelected

var positive = [null, null, null]
var negative = [null, null, null]

func _ready():
	prepareWord()

func prepareWord():
	word = WordManager.get_word(0)

func updateText():
	var formatString = ""
	formatString += getUpgradeString(positive)
	if negative != [null,null]: formatString += "\n" + getUpgradeString(negative)
	information.text = "%s\n%s" % [formatString, word.to_upper()]
	$TextureRect.texture = positive[2]

func getUpgradeString(upgrade : Array):
	if upgrade[0] == null || upgrade[1] == null: return
	match upgrade[0]:
		"SCORE": 
			var formatString = "%s SCORE" % upgrade[1]
			return formatString
		"SHIELD": return "+Shield"
		"BASH": return "+Bash"
		"BLAST": return "+Blast"
		"DECIMATE": return "+Decimate"
		"GRUNT0_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Grunt0" % formatString
		"GRUNT0_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s G0 Speed" % formatString
		"GRUNT1_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Grunt1" % formatString
		"GRUNT1_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s G1 Speed" % formatString
		"GRUNT2_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Grunt2" % formatString
		"GRUNT2_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s G2 Speed" % formatString
		"WIZARD0_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Wizard0" % formatString
		"WIZARD0_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s W0 Speed" % formatString
		"WIZARD1_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Wizard1" % formatString
		"WIZARD1_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s W1 Speed" % formatString
		"WIZARD2_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Wizard2" % formatString
		"WIZARD2_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s W2 Speed" % formatString
		"RUNNER0_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Runner0" % formatString
		"RUNNER0_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s R0 Speed" % formatString
		"RUNNER1_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Runner1" % formatString
		"RUNNER1_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s R1 Speed" % formatString
		"RUNNER2_AMOUNT":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1])
			else: formatString = "+" + str(upgrade[1])
			return "%s Runner2" % formatString
		"RUNNER2_SPEED":
			var formatString
			if upgrade[1] < 0: formatString = str(upgrade[1] * 100) + "%"
			else: formatString = "+" + str(upgrade[1] * 100) + "%"
			return "%s R2 Speed" % formatString

func damageCal():
	emit_signal("upgradeSelected",positive,negative)
