@tool
extends Node
class_name EntityNode

var old_name : String
func _ready():
	# Esperar un frame
	old_name = self.name
	if Engine.is_editor_hint():
		_register_in_editor()
		renamed.connect(renamedentity)

func _register_in_editor():
	
	var root = owner
	
	# Si no hay owner, intentamos el nivel superior (fallback)
	if not root:
		root = get_tree().edited_scene_root
		
	if root and root.has_method("addEntity"):
		root.addEntity(self.name, self)

func renamedentity():
	var root = owner
	if root and root.has_method("changeEntityName"):
		root.changeEntityName(old_name, self.name, self)
	old_name= self.name
