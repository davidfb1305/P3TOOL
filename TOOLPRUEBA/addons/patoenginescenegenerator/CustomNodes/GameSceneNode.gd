@tool
extends Node
class_name  GameSceneNode

@export var Entities : Dictionary[String,EntityNode] = {}


func addEntity(id: String, entityNode : EntityNode) -> void:
	if Entities == null:
		Entities = {}
	Entities[id] = entityNode
	notify_property_list_changed()

func changeEntityName(old_name : String, new_name: String, entityNode : EntityNode):
	if Entities.has(old_name):
		Entities.erase(old_name)
	Entities[new_name] = entityNode
	notify_property_list_changed()
