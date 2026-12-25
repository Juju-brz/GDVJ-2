extends LineEdit

#var _regex := RegEx.new()
#
#func _ready() -> void:
	#_regex.compile("[^0-9]")

func _gui_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		#if (event.ctrl_pressed or event.meta_pressed) and not event.alt_pressed:
			#return
		var c: int = event.unicode
		if c == 0:
			return                                  

		var is_digit := c >= 48 and c <= 57
		var is_dot := c == 46

		if is_digit:
			return
		if is_dot and not text.contains("."):
			return
		accept_event()      
