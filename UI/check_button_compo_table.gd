extends CheckButton

var id = 0

#func _init():
	#id += 1
	##next_id += 1
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	print(id, " id check button")
	EVENTS.delete_all_media.connect(delette_but)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_toggled(toggled_on: bool) -> void:
	EVENTS.checkButTable.emit(id)

func delette_but(idImport):
	if id != idImport:
		pass
	else:
		queue_free()
