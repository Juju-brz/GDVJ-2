extends Control

### VARIABLES ###

static var next_id := 0

var id: int
var idtable
@export var buttonCompoVideo : Button
@export var butplay          : Button
@export var butlock          : Button

var mediaImport : bool = false

#Control Media
var play : bool        = true
var lock : bool        = true


### FUNCTIONS ###

func _init():
	id = next_id
	next_id += 1

func _ready():
	EVENTS.add_button_compo_icon.connect(changeButtonIcon)
	EVENTS.delete_button_icon.connect(delette_icon)
	EVENTS.delete_all_media.connect(delette_all)
	EVENTS.active_change_color.connect(play_show)
	EVENTS.deactive_change_color.connect(unplay_show)
	EVENTS.playlist_run.connect(deactive_button)
	EVENTS.exit_playlist.connect(playlist_finish)
	EVENTS.reset_button_variables.connect(reset_button_variables)
	print("button id ", id, " ", "idtable ", idtable)
	EVENTS.lock_media_shortcut.connect(lock_media_shortcut)

func changeButtonIcon(buttonid, texture):
	if buttonid != id:
		pass
	else:
		buttonCompoVideo.icon = texture
		buttonCompoVideo.expand_icon = true
		mediaImport = true

func _on_button_compo_video_pressed() -> void:
	EVENTS.button_compo.emit(id, idtable)

func _on_but_play_pressed() -> void:
	if mediaImport == false:
		pass
	else:
		EVENTS.play_media.emit(id) ## TO ADD send boolean value for more secure
		if play == false:
			butplay.text = "PLAY"
			play = true
			unplay_show(id)
		else:
			butplay.text = "STOP"
			play = false
			play_show(id)

func _on_but_lock_pressed() -> void:
	if mediaImport == false:
		pass
	else:
		if play == true:
			pass
		else:
			EVENTS.lock_media.emit(id)  ## TO ADD send boolean value for more secure
			lock_media_shortcut(id)
			#if lock == false:
				#butlock.text = "LOCK"
				#lock = true
			#else:
				#butlock.text = "UNLOCK"
				#lock = false

func lock_media_shortcut(idImport):
	if idImport != id:
		pass
	else:
		if lock == false:
			butlock.text = "LOCK"
			lock = true
		else:
			butlock.text = "UNLOCK"
			lock = false

func _on_but_del_pressed() -> void:
	EVENTS.delete_media.emit(id)
	unplay_show(id)

func delette_icon(imageid):
	if id != imageid:
		pass
	else:
		buttonCompoVideo.icon = null
		mediaImport = false
		butlock.text = "UNLOCK"
		butplay.text = "PLAY"
		lock = true

func delette_all(importdtableid):
	if idtable != importdtableid:
		pass
	else:
		EVENTS.delete_media.emit(id)

func play_show(ImportId):
	if id != ImportId:
		pass
	else:
		buttonCompoVideo.modulate = Color(0.916, 0.421, 0.406, 1.0)

func unplay_show(ImportId):
	if id != ImportId:
		pass
	else:
		buttonCompoVideo.modulate = Color("ffffffff")

func unplay_show_table(Importidtable):
	if idtable != Importidtable:
		pass
	else:
		buttonCompoVideo.modulate = Color("ffffffff")

func deactive_button(ImportTableId):
	if idtable != ImportTableId:
		pass
	else:
		butplay.disabled = true
		butlock.disabled = true

func active_button(ImportTableId):
	if idtable != ImportTableId:
		pass
	else:
		butplay.disabled = false
		butlock.disabled = false

func reset_button_variables(idImport):
	if id != idImport:
		pass
	else:
		play = true
		lock = false

func playlist_finish(ImportTableId):
	if ImportTableId != idtable:
		pass
	else:
		butlock.text = "UNLOCK"
		butplay.text = "PLAY"
		active_button(ImportTableId)
		unplay_show_table(ImportTableId)
