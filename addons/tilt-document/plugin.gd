@tool
extends EditorPlugin
func _get_plugin_name(): return "Icosa Gallery"
func _get_plugin_icon(): return EditorInterface.get_editor_theme().get_icon("GridMap", "EditorIcons")

var gltf : IcosaGLTF



func _enter_tree():
	gltf = IcosaGLTF.new()
	GLTFDocument.register_gltf_document_extension(gltf)



	var settings = EditorInterface.get_editor_settings()
	settings.set_setting("docks/filesystem/other_file_extensions", "ico,icns,bin")

	# Register global shader parameters for Icosa brush lighting
	_register_global_shader_parameters()


func _exit_tree():

	GLTFDocument.unregister_gltf_document_extension(gltf)
	
	_unregister_global_shader_parameters()
	
	var settings = EditorInterface.get_editor_settings()
	settings.set_setting("docks/filesystem/other_file_extensions", "ico,icns")




func _register_global_shader_parameters():
	# Light 0 (main light)
	if not RenderingServer.global_shader_parameter_get("u_SceneLight_0_direction"):
		RenderingServer.global_shader_parameter_add("u_SceneLight_0_direction",
			RenderingServer.GLOBAL_VAR_TYPE_VEC3, Vector3(0, -1, 0))
	if not RenderingServer.global_shader_parameter_get("u_SceneLight_0_color"):
		RenderingServer.global_shader_parameter_add("u_SceneLight_0_color",
			RenderingServer.GLOBAL_VAR_TYPE_COLOR, Color.WHITE)

	# Light 1 (secondary light)
	if not RenderingServer.global_shader_parameter_get("u_SceneLight_1_direction"):
		RenderingServer.global_shader_parameter_add("u_SceneLight_1_direction",
			RenderingServer.GLOBAL_VAR_TYPE_VEC3, Vector3(0, 1, 0))
	if not RenderingServer.global_shader_parameter_get("u_SceneLight_1_color"):
		RenderingServer.global_shader_parameter_add("u_SceneLight_1_color",
			RenderingServer.GLOBAL_VAR_TYPE_COLOR, Color(0.5, 0.5, 0.5, 1.0))

	# Ambient light
	if not RenderingServer.global_shader_parameter_get("u_ambient_light_color"):
		RenderingServer.global_shader_parameter_add("u_ambient_light_color",
			RenderingServer.GLOBAL_VAR_TYPE_COLOR, Color(0.2, 0.2, 0.2, 1.0))

func _unregister_global_shader_parameters():
	RenderingServer.global_shader_parameter_remove("u_SceneLight_0_direction")
	RenderingServer.global_shader_parameter_remove("u_SceneLight_0_color")
	RenderingServer.global_shader_parameter_remove("u_SceneLight_1_direction")
	RenderingServer.global_shader_parameter_remove("u_SceneLight_1_color")
	RenderingServer.global_shader_parameter_remove("u_ambient_light_color")
