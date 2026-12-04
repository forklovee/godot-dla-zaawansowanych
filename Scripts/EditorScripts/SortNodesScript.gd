@tool
extends EditorScript

func _run() -> void:
	var root := EditorInterface.get_edited_scene_root()
	if !root:
		return
	
	var pickables_node := _get_or_create_node(root, "Pickables")
	for ch in root.get_children():
		if ch is Pickable and ch.get_parent() != pickables_node:
			ch.reparent(pickables_node)


func _get_or_create_node(root: Node, node_name: String) -> Node:
	var node := root.get_node_or_null(node_name)
	if node:
		return node
	node = Node2D.new()
	node.name = node_name
	root.add_child(node)
	node.owner = root
	return node
