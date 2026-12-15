extends Node

const TILE_SIZE = 16
const CHUNK_SIZE = 24
var CAMERA_ZOOM := 1.0: # Default is 1
	set(new_value): 
		SignalBus.camera_zoom_changed.emit(new_value)
var PLAYER_SPEED := 7 # Default is 7
var ZONE_DETECTION_AREA_INCREASE := 0 # Extra tiles inbetween zones detection (for preloading and waiting to deload)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Fullscreen"):
		var mode := DisplayServer.window_get_mode()
		var is_window: bool = mode != DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if is_window else DisplayServer.WINDOW_MODE_WINDOWED)

enum ZONE_NAMES { 
	MTS024_SUND, 
	MTS028_SUND_FIELDS, 
	MTS023_CLAIRVOYANT_RISE, 
	MTS025_SUND_SLOPE, 
	MTS019_BEARFALL, 
	MTS018_REDROCK_SPAN,
	MTS029_WHISPERCREEK_CHASM,
	MTS031_DUSKTHORN_GROVE,
}

const ZONE_UIDS: Dictionary[ZONE_NAMES, String] = {
	ZONE_NAMES.MTS024_SUND: "uid://qhvrd0ywc85l",
	ZONE_NAMES.MTS028_SUND_FIELDS: "uid://j3rpiiqfmt12",
	ZONE_NAMES.MTS023_CLAIRVOYANT_RISE: "uid://btha5xug2urfc",
	ZONE_NAMES.MTS025_SUND_SLOPE: "uid://b6wmwr84e51cr",
	ZONE_NAMES.MTS019_BEARFALL: "uid://bycigh15ekbdj",
	ZONE_NAMES.MTS018_REDROCK_SPAN: "uid://b48gq33vn1cad",
	ZONE_NAMES.MTS029_WHISPERCREEK_CHASM: "uid://ddgvhqavwuuog",
	ZONE_NAMES.MTS031_DUSKTHORN_GROVE: "uid://bklcefi3q0fkk"
}
