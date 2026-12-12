@tool
@icon("res://addons/Mournguard-ECS/Entity/icon.png")
class_name Entity extends TypeAccessor3D

signal transform_changed
signal on_entity_ready

static var Id: int = 0
static var Instances: Dictionary = {}

static func ById(id: int) -> Entity: return Instances[id]

@export var display_name: String
@export var portrait: Texture2D
@export var description: String
@export var flavor_text: String

var unique_id: int

var _component_cache: Dictionary = {}

func _init() -> void:
	unique_id = Id
	Instances[unique_id] = self
	Id += 1

func _ready() -> void:
	set_notify_transform(true)
	child_order_changed.connect(_on_child_order_changed)
	on_entity_ready.emit()

func _on_child_order_changed() -> void:
	update_configuration_warnings()

func C(property: Variant) -> Component:
	if _component_cache.has(property):
		return _component_cache[property]
	else:
		_component_cache[property] = __(property)
		return _component_cache[property]

func get_ids() -> String:
	var out: String = "Entity: " + str(get_instance_id()) + " ("
	var first: bool = true
	for c in get_children():
		if c is Component:
			out += (", " if !first else "") + c.get_script().get_global_name() + ": " + str(c.get_instance_id())
			first = false
	return out + ")"
