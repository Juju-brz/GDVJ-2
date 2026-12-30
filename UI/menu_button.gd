extends MenuButton

@export var compoVideo : Control
var popup 
signal item_check(id : int)
signal item_uncheck(id : int)
var idtable

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	popup = self.get_popup()
	popup.index_pressed.connect(_on_index_pressed)
	idtable = compoVideo.idtable

func _on_index_pressed(index: int) -> void:
	popup.set_item_checked(index, not popup.is_item_checked(index))
	var checked :bool = not popup.is_item_checked(index)
	if checked:
		cancel_effect(index)
	else:
		effects(index)

func effects(index):
	print("_effects")
	item_check.emit(index)
	EVENTS.active_filter.emit(idtable, index)

func cancel_effect(index):
	print("cancel effect")
	item_uncheck.emit(index)
	EVENTS.deactive_filter.emit(idtable, index)
