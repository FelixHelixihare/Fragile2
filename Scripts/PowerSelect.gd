extends TextureRect

@export var word = "Bash"
@export var effect = "Bash"

func hit(new_text : String):
	if new_text.to_upper() == word.to_upper(): return true
	return false
