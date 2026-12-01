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
var hide : bool        = true
var lock : bool        = false

var alreadymedia = false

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
	EVENTS.send_stop_playlist.connect(unplay_show)
	EVENTS.playlist_run.connect(deactive_button)
	EVENTS.exit_playlist.connect(active_button)
	EVENTS.reset_button_variables.connect(reset_button_variables)
	print("button id ", id, " ", "idtable ", idtable)
	#buttonCompoVideo.modulate = Color("ffffffff")

func changeButtonIcon(buttonid, texture):
	if buttonid != id:
		pass
	else:
		buttonCompoVideo.icon = texture
		buttonCompoVideo.expand_icon = true
		mediaImport = true

func _on_button_compo_video_pressed() -> void:
	#if alreadymedia == true:
		#EVENTS.delete_media.emit(id)
	EVENTS.button_compo.emit(id, idtable)
	alreadymedia = true

func _on_but_play_pressed() -> void:
	if mediaImport == false:
		pass
	else:
		EVENTS.play_media.emit(id)
		if hide == false:
			butplay.text = "PLAY"
			hide = true
			unplay_show(id)
		else:
			butplay.text = "STOP"
			hide = false
			play_show(id)

func _on_but_lock_pressed() -> void:
	if mediaImport == false:
		pass
	else:
		EVENTS.lock_media.emit(id)
		if lock == false:
			butlock.text = "UNLOCK"
			lock = true
		else:
			butlock.text = "LOCK"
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
		butlock.text = "LOCK"
		butplay.text = "PLAY"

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
		hide = true
		lock = false
