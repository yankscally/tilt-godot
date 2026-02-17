#class_name IcosaGLTF
#extends GLTFDocumentExtension
#
#func _import_post(state: GLTFState, root: Node3D) -> Error:
	#if root:
		## Find all directional lights in the imported scene
		#var directional_lights = _find_directional_lights(root)
		#
		## Update global shader parameters for the first 2 lights
		#for i in range(min(2, directional_lights.size())):
			#var light = directional_lights[i]
			#_update_global_shader_parameter_for_light(i, light)
	#
	#return OK
#
#func _update_global_shader_parameter_for_light(light_index: int, light: DirectionalLight3D):
	## DirectionalLight3D's light direction is along its -Z axis
	#var light_direction = -light.global_transform.basis.z
	#light_direction = light_direction.normalized()
	#
	#var light_color = light.light_color * light.light_energy
	#
	## Set global shader parameters
	#RenderingServer.global_shader_parameter_set("u_SceneLight_%s_direction" % light_index, light_direction)
	#RenderingServer.global_shader_parameter_set("u_SceneLight_%s_color" % light_index, light_color)
#
#func _find_directional_lights(node: Node) -> Array[DirectionalLight3D]:
	#var lights: Array[DirectionalLight3D] = []
	#
	#if node is DirectionalLight3D:
		#lights.append(node)
	#
	#for child in node.get_children():
		#lights.append_array(_find_directional_lights(child))
	#
	#return lights
