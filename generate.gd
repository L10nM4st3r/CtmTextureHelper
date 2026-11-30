extends Control

const  CORNER_COLOR = Color("#29f91d")
const  SIDE_WALL_COLOR = Color("#cb1fd5")
const  TOP_WALL_COLOR = Color("#404aeb")

var save_image :Image

var image_size := Vector2(16, 16)

var chosen_image :String


func _ready() -> void:
	$saveDialog.root_subfolder = OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)
	$loadDialog.root_subfolder = OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)


func _on_pick_file_pressed() -> void:
	$loadDialog.popup_file_dialog()



func _on_load_dialog_file_selected(path: String) -> void:
	chosen_image = path
	$v/HBoxContainer2/regenerate.show()
	
	image_size.x = $v/HBoxContainer2/size_x.value
	image_size.y = $v/HBoxContainer2/size_y.value
	
	var image_scale = (Vector2(16, 16) / image_size)
	
	
	var file := Image.load_from_file(path)
	var file_base := Image.load_from_file("res://base_" + str(int($v/HBoxContainer2/outline_width.value)) + "_pixel.png")
	var output_image := Image.create_empty(file_base.get_width() / image_scale.x, file_base.get_height() / image_scale.y, false, Image.FORMAT_RGBA8)
	
	for x in file_base.get_width() / image_scale.x:
		for y in file_base.get_height() / image_scale.y:
			@warning_ignore("narrowing_conversion")
			var local_coords := Vector2(wrapi(x, 0, image_size.x), wrapi(y, 0, image_size.y))
			
			var insert_pixel := file_base.get_pixel(x * image_scale.x, y * image_scale.y)
			
			if insert_pixel == CORNER_COLOR:
				insert_pixel = file.get_pixelv(local_coords + Vector2(image_size.x * 3, 0))
			elif insert_pixel == TOP_WALL_COLOR:
				insert_pixel = file.get_pixelv(local_coords + Vector2(image_size.x * 2, 0))
			elif insert_pixel == SIDE_WALL_COLOR:
				insert_pixel = file.get_pixelv(local_coords + Vector2(image_size.x, 0))
			else:
				insert_pixel = file.get_pixelv(local_coords)
			
			output_image.set_pixel(x, y, insert_pixel)
	
	$v/preview.texture = ImageTexture.create_from_image(output_image)
	save_image = output_image


func _on_save_pressed() -> void:
	$saveDialog.popup_file_dialog()


func _on_save_dialog_dir_selected(dir: String) -> void:
	# Save every 16/16 area as a seperate image
	
	var image_index = 0
	for x_frame in 12:
		for y_frame in 4:
			if x_frame == 11 and y_frame == 3:
				break # Do not generate the last frame
			
			var start_coords = Vector2i(image_size) * Vector2i(x_frame, y_frame)
			var end_coords = Vector2i(image_size) * Vector2i(x_frame + 1, y_frame + 1)
			
			@warning_ignore("narrowing_conversion")
			var image = Image.create_empty(image_size.x, image_size.y, false, Image.FORMAT_RGBA8)
			image.blend_rect(save_image, Rect2i(start_coords, end_coords), Vector2i.ZERO)
			
			image.save_png(dir.path_join(str(image_index) + ".png"))
			image_index += 1


func _on_regenerate_pressed() -> void:
	_on_load_dialog_file_selected(chosen_image)
