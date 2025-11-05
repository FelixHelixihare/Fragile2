extends CharacterBody2D

@export var orbitSpeed = 64
@export var orbitRadius = 128
var curAngle = Vector2()

var shardEmitter

@export var barycenter = Vector2()

func _ready():
	curAngle = cartesian2polar(position.x - barycenter.x, position.y - barycenter.y)

func _physics_process(delta):
	curAngle.y += (orbitSpeed * PI * delta) / orbitRadius
	var newVector = Vector2() 
	newVector.x = cos(curAngle.y) * orbitRadius + barycenter.x
	newVector.y = sin(curAngle.y) * orbitRadius + barycenter.y
	position = newVector
