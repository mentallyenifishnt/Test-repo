extends Area2D

func _on_body_entered(body):
	var child = body.get_node_or_null("Score")
	if child and child.has_method("Add_Score"):
		child.Add_Score()
	
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
