class_name FolderSelector
extends HBoxContainer

@export var title: String
@onready var _label: Label = %Label
@onready var _line_edit: LineEdit = %LineEdit
@onready var _button: Button = %Button
@onready var _file_dialog: FileDialog = %FileDialog

## Property containing gathered directory path
var directory_path: String

func _ready() -> void:
	_label.text = title
	_button.pressed.connect(_open_folder_dialog)
	_file_dialog.dir_selected.connect(_on_folder_selected)

func _open_folder_dialog() -> void:
	_file_dialog.visible = true

func _on_folder_selected(selected_directory_path: String) -> void:
	_line_edit.text = selected_directory_path
	directory_path = selected_directory_path
