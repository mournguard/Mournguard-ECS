@tool
class_name BodyTransformAdjuster extends Node3D

var _entity: Entity:
	get():
		if !_entity:
			var parent := get_parent()
			if parent is Component:
				_entity = parent.E()
		return _entity

func _ready() -> void:
	set_notify_transform(true)

func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSFORM_CHANGED:
		if global_position != _entity.global_position:
			_entity.global_position = global_position
			position = Vector3.ZERO
			#print(position)

		if global_rotation != _entity.global_rotation:
			_entity.global_rotation = global_position
			rotation = Vector3.ZERO

		if scale != _entity.scale:
			_entity.scale = scale
			scale = Vector3.ONE
