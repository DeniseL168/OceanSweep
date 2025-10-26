extends Button

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	
func _on_pressed():
	get_node("../window").visible = false
	get_node("../ColorRect").visible = false
	
	self.visible = false

	# Assuming the nodes for the audio stream player and the audio player are named "AudioStreamPlayer" and "AudioPlayer"
	var audio_stream_player = get_node("../AudioStreamPlayer")
	var audio_player = get_node("../AudioPlayer")
	
	if audio_stream_player:
		audio_stream_player.stop()
		
	if audio_player:
		audio_player.stop()
