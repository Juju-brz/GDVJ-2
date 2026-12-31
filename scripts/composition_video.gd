extends Control

### VARIABLES ###

#var animplay      = false

@export var window : Window
var idtable   : int
var blendmode : int = 0
@export var butclip : Button
@export var menubut : MenuButton

# Playlist
var playing_clip_on_Playlist : int
var playlist      = false
var stop_playlist = false
var numberanim : Array
var looptime   : int
var popup 
var run_count := 0
@export var filter_control : Window
var run_token := 0
@export var compo_table_window : Window
signal local_signal_anim_finish

### FUNCTIONS ###

func _ready() -> void:
	EVENTS.add_id_media.connect(add_id_array)
	EVENTS.delete_media.connect(delete_id_array)
	EVENTS.anim_finish.connect(animation_finish)
	EVENTS.check_loop_blend_mode.connect(check_anim_blend_mode_loop)
	EVENTS.checkButTable.connect(hide_table)
	#print(idtable, "idtable")


func add_id_array(id, tableid):
	if idtable != tableid:
		pass
	else:
		var d = id
		if d in numberanim:
			pass 
		else:
			numberanim.append(id)
			numberanim = quicksort(numberanim)
			#numberanim.sort() ## To Try
			print("anim import array ","id", numberanim)

func delete_id_array(idImport):
	#if id != idImport:
		#pass
	#else:
		numberanim.erase(idImport)
		print("anim delette ","id", numberanim)


func playlist_on():
	if numberanim.is_empty() || numberanim.size() == 1:
		pass
	else:
		run_count += 1
		run_token += 1
		var my_token := run_token 
		#print("playlist_on #", run_count)
		print("playlist_on #", run_count, " | node : ", get_instance_id())
		EVENTS.anim_stop.emit(idtable)
		EVENTS.playlist_run.emit(idtable) 
		while stop_playlist == false:
			### INITIALIZATION OF LOOP 
			var playnumberanim = numberanim ## TEST
			#print("array anim ",playnumberanim)
			for i in playnumberanim: ## BUG HERE
				print("play number anim ",playnumberanim)
				print("i = ",i)
				
				playing_clip_on_Playlist = i
				EVENTS.anim_play.emit(i, idtable, looptime)
				await local_signal_anim_finish 
				if my_token != run_token:
					return #Destroy Coroutine

func animation_finish(idtableImport, idImport):
	if idtable != idtableImport || playing_clip_on_Playlist != idImport:
		pass
	else:
		#print("anim finish ",idtableImport, idImport )
		local_signal_anim_finish.emit()

## REORGANIZE ARRAY ANIM ##
func quicksort(list: Array):
	if list.size() <= 1: 
		return list  
	  
	var pivot = list[0] #WTF !!!??
	  
	var little = []  
	var big = []
	#print("pivot", pivot)
	
	for number in list:  
		if number < pivot:  
			little.append(number)  
		if number > pivot:  
			big.append(number)  
	
	return quicksort(little) + [pivot] + quicksort(big)

func _on_line_edit_text_submitted(new_text: String) -> void:
	#GLOBAL.loop = new_text.to_int()
	looptime = new_text.to_int()
	EVENTS.loop_time.emit(looptime, idtable)

func _on_clip_play_but_pressed() -> void: ## WHEN CLICK TWICE OR MORE BUG
	stop_playlist = false
	#butclip.text = "STOP PLAYLIST"
	#print("playlist but pressed")
	playlist_on()

func _on_stop_play_but_pressed() -> void: 
	stop_playlist = true
	EVENTS.exit_playlist.emit(idtable)
	#EVENTS.send_stop_playlist.emit(idtable)

func _on_del_all_but_pressed() -> void:
	if idtable != idtable:
		pass
	else:
		self.queue_free()
		EVENTS.delete_all_media.emit(idtable)

func _on_blend_mode_option_but_item_selected(index: int) -> void:
	EVENTS.change_blend_mode.emit(index, idtable)
	blendmode = index
	print("blendmode ", blendmode)

func check_anim_blend_mode_loop(importtableid):
	if idtable != importtableid:
		pass
	else:
		EVENTS.checkloop_blend_mode_answer.emit(idtable, looptime, blendmode )

func hide_table(idImport):
	if idtable != idImport:
		pass
	else:
		compo_table_window.visible = !compo_table_window.visible

### FILTER ###

func _on_option_button_item_selected(index: int) -> void:
	EVENTS.send_filter.emit(idtable, index)


func _on_check_button_toggled(toggled_on: bool) -> void:
	filter_control.visible = toggled_on
