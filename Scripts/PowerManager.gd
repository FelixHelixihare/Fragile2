extends Control

@onready var tween = get_tree().create_tween().bind_node(self)
@onready var powerHolders = [$POWER1,$POWER2,$POWER3]
@onready var powerSelectHolder = $PowerSelect
var powers = ["Burst","Sludge"]
var word = "POWER"

func _ready():
	tween.stop()
	tween.set_parallel(true)
	applyPowers()

func applyPowers():
	for n in 3:
		if powers.size() > n:
			applyPower(powerHolders[n],powers[n])
		else:
			powerHolders[n].visible = false
			powerHolders[n].passive = true

func beginAllCooldowns(): for pH in powerHolders: pH.beginCooldown()
func endAllCooldowns(): for pH in powerHolders: pH.endCooldown()

func applyPower(powerHolder,power : String):
	if !WordManager.Powers.has(power): return
	
	var relevantEntry = WordManager.Powers[power]
	var keys = relevantEntry.keys()
	for k in keys:
		if k in powerHolder: powerHolder.set(k,relevantEntry[k])
	powerHolder.visible = true
	powerHolder.applyTextures()

func showPowerSelect(): $PowerSelect.visible = true
func hidePowerSelect(): $PowerSelect.visible = false

func hit(new_text : String):
	if get_tree().paused: return
	for pH in powerHolders:
		if pH.hit(new_text):
			if pH.effect in self: call(pH.effect)

func selectPower(new_text : String):
	for pS in powerSelectHolder.get_children():
		if pS.word.to_upper() == new_text.to_upper():
			if powers.size() > 2:
				powers.remove_at(0)
			powers.append(pS.effect)
			break
	for pH in powerHolders:
		if pH.word.to_upper() == new_text.to_upper():
			powers.erase(pH.effect)
			break
	
	refreshPowerSelectTextures()
	applyPowers()

func refreshPowerSelectTextures():
	for pS in powerSelectHolder.get_children():
		if powers.has(pS.effect): pS.texture = WordManager.Powers[pS.effect].backTexture
		else: pS.texture = WordManager.Powers[pS.effect].frontTexture

func resetTween():
	if tween:
		tween.kill()
		tween = create_tween().bind_node(self)
		tween.stop()
		tween.set_parallel(true)

func Bash():
	var newArray = get_tree().get_nodes_in_group("PowerVisible")
	for node in newArray: node.bash()
func Blast():
	var newArray = get_tree().get_nodes_in_group("PowerVisible")
	for node in newArray: node.hit()
func Burst():
	var newArray = get_tree().get_nodes_in_group("PowerVisible")
	for node in newArray: node.damage += 1
func Sweep():
	resetTween()
	var newArray = get_tree().get_nodes_in_group("PowerVisible")
	for node in newArray:
		tween.tween_property(node,"position",node.position + Vector2(512,0),3.0).set_trans(Tween.TRANS_QUAD)
	tween.play()
func Sludge():
	resetTween()
	var newArray = get_tree().get_nodes_in_group("PowerVisible")
	for node in newArray:
		tween.tween_property(node,"speed",0,1.0)
	tween.play()
func Flash():
	var newArray = get_tree().get_nodes_in_group("PowerVisible")
	for node in newArray: node.prepareWords()
