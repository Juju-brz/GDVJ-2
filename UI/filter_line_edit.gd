extends LineEdit

@export var compoVideo : Control
var v : float
var speed : float = GLOBAL.BPM.to_float() 
#Global.bpm
var idtable
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	EVENTS.BPM_changed.connect(new_bpm)
	idtable = compoVideo.idtable


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#v += delta
	#print(v)


#func _on_text_changed(new_text: String) -> void:
	#v = new_text.to_float()
	#EVENTS.filter_option.emit(idtable, v)


func new_bpm(BPM : String):
	speed = GLOBAL.BPM.to_float() 
	print("BPM filter " , speed)


func _on_text_submitted(new_text: String) -> void:
	v = new_text.to_float()
	EVENTS.filter_option.emit(idtable, new_text)


func _on_repeat_slider_value_changed(value: float) -> void:
	self.text = str(value)
	EVENTS.filter_option.emit(idtable, self.text)
