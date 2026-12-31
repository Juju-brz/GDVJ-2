extends Node

### SIGNALS ###

signal code_pushed(code : String)                         #Compile new Shader Code
#signal color_changed(bg_color: Color)
signal seleted_changed(is_dragging: bool)                 #to delette
#signal loading_screen(time:float)
signal BPM_changed(BPM : String)
## CODE ##
#signal send_function(function : String)

### MEDIA ####
signal button_compo(id :int)                               #Active import video with ID to media Import
signal add_button_compo_icon(id : int , icon: Texture2D)   #create Icon on Button
signal delete_button_icon
signal play_media(id : int)                                #Play Media
signal lock_media(id : int)
signal lock_media_shortcut(id : int)
signal add_id_media(id : int, idTable : int)               # When animation create assign  an ID
signal delete_media(id : int)
signal delete_all_media()
signal reset_button_variables(id : int)
signal compotable(idtable: String)                     #verify is useful
signal change_blend_mode(index : int, idtable : int)
signal check_loop_blend_mode(idtable : int)
signal checkloop_blend_mode_answer(idtable : int, loop : int , BlendMode: int)

#signal deactive_other_button()

# Playlist #
signal anim_stop(idtable : int)
signal anim_play(id : int, idTable : int, looptime : int)
signal anim_finish(idTable : int, id : int)
signal loop_time(looptime : int, idTable : int)
signal exit_playlist(idTable : int)
signal playlist_run(idTable : int)

# button #
signal active_change_color(id :int)
signal deactive_change_color(id : int)
signal send_stop_playlist(idtable : int)

# Filter #
#signal send_filter(idtable : int, index : int)
signal active_filter(idtable : int, index : int)
signal deactive_filter(idtable : int, index : int)
signal filter_repeat(idtable : int, index : int)
signal filter_option(idtable : int, value : String)


signal checkButTable(idtable : int)
