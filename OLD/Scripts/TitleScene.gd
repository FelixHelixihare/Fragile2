extends Node2D

@onready var EthericType = $CanvasLayer/EthericType
@onready var player = $Player
@onready var orbuttons = [$Orbutton,$Orbutton2,$Orbutton3,$Orbutton4,$Orbutton5]
@onready var Aperture = $CanvasLayer/Sprite2D
@onready var Title =  $TextureRect

@export var radius = 1024
@onready var tween = $Tween
var closing = false
var justEnterred = true
var TitlePosition
var BobAmplitude = 16
var time = 0
var BobSpeed = 0.5

var titleSharder

func _ready():
	var shardEmitter = load("res://ShardEmitter.tscn")
	for satellite in orbuttons:
		var newEmitter = shardEmitter.instantiate()
		newEmitter.texture = satellite.get_node("MenuButton").texture
		add_child(newEmitter)
		newEmitter.position = Vector2(0,-100)
		satellite.shardEmitter = newEmitter
	
	TitlePosition = Title.position.y
	var newSharder = shardEmitter.instantiate()
	newSharder.texture = Title.texture
	newSharder.shardsNumber = 50
	newSharder.lifetime = 2
	add_child(newSharder)
	newSharder.position = Vector2(0,-100)
	titleSharder = newSharder
	
	tween.interpolate_property(self,"radius",0,1024,1,Tween.TRANS_LINEAR,Tween.EASE_IN_OUT)
	tween.start()
	EthericType.grab_focus()

func _on_EthericType_text_entered(new_text):
#	print(new_text.to_upper())
	EthericType.text = ""
	
	for node in get_tree().get_nodes_in_group("validTargets"):
		if node.word.to_lower() == new_text.to_lower():
			node.damageCal()

func _process(delta):
	time += delta
	if Title != null:
		Title.position.y = TitlePosition + sin(time) * BobAmplitude * BobSpeed
	Aperture.material.set("shader_param/r",radius)

func _on_Play_buttonSelected(type):
#	orbuttons.shardEmitter.position = orbuttons.position
#	orbuttons.shardEmitter.shatter()
#	orbuttons.queue_free()
#	tween.interpolate_property(self,"radius",1024,0,1,Tween.TRANS_LINEAR,Tween.EASE_IN_OUT)
#	tween.start()
	
	match type:
		"play": 
			orbuttons[0].shardEmitter.position = orbuttons[0].position
			orbuttons[0].shardEmitter.shatter()
			orbuttons[0].queue_free()
			tween.interpolate_property(self,"radius",1024,0,1,Tween.TRANS_LINEAR,Tween.EASE_IN_OUT)
			tween.start()
		"felixHelixihare": 
			orbuttons[1].shardEmitter.position = orbuttons[1].position
			orbuttons[1].shardEmitter.shatter()
			orbuttons[1].queue_free()
#			moveToCredits()
		"hytroEyes": 
			orbuttons[2].shardEmitter.position = orbuttons[2].position
			orbuttons[2].shardEmitter.shatter()
			orbuttons[2].queue_free()
#			moveToCredits()
		"credits0": 
			orbuttons[3].shardEmitter.position = orbuttons[3].position
			orbuttons[3].shardEmitter.shatter()
			orbuttons[3].queue_free()
#			moveToCredits()
		"credits1": 
			orbuttons[4].shardEmitter.position = orbuttons[4].position
			orbuttons[4].shardEmitter.shatter()
			orbuttons[4].queue_free()
#			moveToCredits()

func moveToCredits():
	var newBarycenter = $Label.position + ($Label.size/2)
	for node in orbuttons:
		var distance = cartesian2polar(node.position.x - newBarycenter.x, node.position.y - newBarycenter.y)
		node.barycenter = newBarycenter
		tween.interpolate_property(node,"orbitRadius",distance.x,node.orbitRadius, 3, Tween.TRANS_CUBIC,Tween.EASE_IN_OUT)
		node.curAngle.y = distance.y
		node.orbitRadius = distance.x
	tween.interpolate_property($Camera2D,"position",Vector2(512,300),Vector2(1536,300),3,Tween.TRANS_CUBIC,Tween.EASE_IN_OUT)
	tween.start()

func _on_Tween_tween_completed(object, _key):
	if object == self:
		if closing:
			get_tree().change_scene_to_file("res://GameMaster.tscn")
		else: closing = true

func _on_TextureRect_buttonSelected(_type):
	titleSharder.position.x = Title.position.x + (Title.size.x / 2)
	titleSharder.position.y = Title.position.y + (Title.size.y / 2)
	titleSharder.shatter()
	Title.queue_free()
