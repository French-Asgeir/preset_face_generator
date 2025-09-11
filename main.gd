extends Control

@onready var _background_selector: FolderSelector = %BackgroundSelector
@onready var _faces_selector: FolderSelector = %FacesSelector
@onready var _hats_selector: FolderSelector = %HatsSelector
@onready var _glasses_selector: FolderSelector = %GlassesSelector

func _get_files() -> void:
	var background_files = DirAccess.open(_background_selector.directory_path).get_files()
	var faces_files = DirAccess.open(_faces_selector.directory_path).get_files()
	var hats_files = DirAccess.open(_hats_selector.directory_path).get_files()
	var glasses_files = DirAccess.open(_glasses_selector.directory_path).get_files()
