extends Control

@export var repeatBox : VBoxContainer
@export var compoVideo : Control
var idtable
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#pass
	idtable = compoVideo.idtable
	#EVENTS.active_filter.emit(idtable, index)
	EVENTS.active_filter.connect(repeat_box_visible)
	EVENTS.deactive_filter.connect(repeat_box_invisible)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func repeat_box_visible(idtableImport, index):
	if idtableImport != idtable:
		pass
	else:
		#var truc = index
		repeatBox.visible = true
		print("truc")
		#pass

func repeat_box_invisible(idtable, index):
	
	repeatBox.visible = false
	#pass
