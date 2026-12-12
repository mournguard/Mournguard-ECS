@tool
class_name Body extends Component

signal enabled
signal disabled

static func IsBodyCollider(node: Node) -> bool:
	return node.get_parent() and node.get_parent() is Body and node.get_parent().get_parent() and node.get_parent().get_parent() is Entity

func get_collision_object() -> CollisionObject3D: return %Body

func get_navigation_agent() -> NavigationAgent3D:
	var navagent := %NavigationAgent3D if has_node("%NavigationAgent3D") else null
	return navagent

func _get_configuration_warnings() -> PackedStringArray: return super()

func _get_configuration_requirements() -> Array[Variant]: return []

func enable() -> void:
	get_collision_object().process_mode = Node.PROCESS_MODE_INHERIT
	get_collision_object().visible = true
	enabled.emit()

func disable() -> void:
	get_collision_object().visible = false
	get_collision_object().process_mode = Node.PROCESS_MODE_DISABLED
	disabled.emit()
