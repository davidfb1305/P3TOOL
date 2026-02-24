@tool
extends EditorPlugin


func _enable_plugin() -> void:
	# Add autoloads here.
	pass


func _disable_plugin() -> void:
	# Remove autoloads here.
	pass


func _enter_tree():
	# add_custom_type(nombre, tipo_base, script, icono)
	add_custom_type("GameSceneNode", "Node", preload("res://addons/patoenginescenegenerator/CustomNodes/GameSceneNode.gd"), preload("res://icon.svg"))

func _exit_tree():
	remove_custom_type("GameSceneNode")
