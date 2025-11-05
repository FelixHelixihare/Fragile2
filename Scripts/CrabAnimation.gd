extends Node2D

@onready var animator = $AnimationPlayer
#@onready var clawAnimator = $AnimationPlayer2

var clawsOpen = false

func _ready(): animator.play("bashed")

func _on_button_pressed():
#	if clawsOpen:
#		clawsOpen = false
#		clawAnimator.play_backwards("openClaws")
#	else:
#		clawsOpen = true
#		clawAnimator.play("openClaws")
#
#	if clawsOpen:
#		clawsOpen = false
#		animator.play("walk",0.5)
#	else:
#		clawsOpen = true
#		animator.play("bashed",0.5,0.25)
	
	animator.play("bashRecover")
#	await animator.animation_finished
	animator.play("walk",1)
