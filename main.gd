extends Control

@onready var _background_selector: FolderSelector = %BackgroundSelector
@onready var _faces_selector: FolderSelector = %FacesSelector
@onready var _hats_selector: FolderSelector = %HatsSelector
@onready var _glasses_selector: FolderSelector = %GlassesSelector
@onready var _result_selector: FolderSelector = %ResultSelector
@onready var _generate_button: Button = %GenerateButton
@onready var sub_viewport: SubViewport = %SubViewport

@onready var _background_rect: TextureRect = %BackgroundRect
@onready var _face_rect: TextureRect = %FaceRect
@onready var _glass_rect: TextureRect = %GlassRect
@onready var _hat_rect: TextureRect = %HatRect

var _path_separator: String

func _ready() -> void:
	if OS.has_feature("windows"):
		_path_separator = '\\'
	else:
		_path_separator = '/'
	
	_generate_button.pressed.connect(_on_generate_pressed)


func _on_generate_pressed() -> void:
	if (
		_result_selector.directory_path == '' or
		_background_selector.directory_path == '' or
		_faces_selector.directory_path == '' or
		_glasses_selector.directory_path == '' or
		_hats_selector.directory_path == ''
	) :
		return
	
	sub_viewport.get_texture().get_image().save_png(_result_selector.directory_path + _path_separator + 'blank.png')
	
	var backgrounds_array: Array[ImageTexture] = _get_files(DirAccess.open(_background_selector.directory_path))
	var faces_array: Array[ImageTexture] = _get_files(DirAccess.open(_faces_selector.directory_path))
	var glasses_array: Array[ImageTexture] = _get_files(DirAccess.open(_glasses_selector.directory_path))
	var hats_array: Array[ImageTexture] = _get_files(DirAccess.open(_hats_selector.directory_path))
	
	
	for background_id: int in range(len(backgrounds_array)):
		print(background_id)
		_background_rect.texture = backgrounds_array[background_id]
		
		for face_id: int in range(len(faces_array)):
			_face_rect.texture = faces_array[face_id]
			
			for glass_id: int in range(len(glasses_array)):
				_glass_rect.texture = glasses_array[glass_id]
				
				for hat_id: int in range(len(hats_array)):
					_hat_rect.texture = hats_array[hat_id]
					
					await get_tree().process_frame
					await get_tree().process_frame
					
					sub_viewport.get_texture().get_image().save_png(
						_result_selector.directory_path +
						_path_separator +
						'result_' +
						str(background_id) + str(face_id) + str(glass_id) + str(hat_id) +
						'.png'
					)

func _get_files(folder_directory: DirAccess) -> Array[ImageTexture]:
	var image_array: Array[ImageTexture]
	for file_name: String in folder_directory.get_files():
		if file_name.ends_with('.png'):
			var current_image : Image = Image.new()
			current_image.load(folder_directory.get_current_dir() + _path_separator + file_name)
			var current_image_texture: ImageTexture = ImageTexture.create_from_image(current_image)

			image_array.append(current_image_texture)
	
	return image_array
