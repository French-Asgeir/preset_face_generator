class_name FolderSelector
extends HBoxContainer

@export var title: String
@onready var label: Label = %Label
@onready var line_edit: LineEdit = %LineEdit
@onready var button: Button = %Button
@onready var file_dialog: FileDialog = %FileDialog

func _ready() -> void:
	label.text = title
	button.pressed.connect(_open_folder_dialog)
	file_dialog.dir_selected.connect(_on_folder_selected)


func _open_folder_dialog() -> void:
	file_dialog.visible = true

func _on_folder_selected(directory_path: String) -> void:
	line_edit.text = directory_path
