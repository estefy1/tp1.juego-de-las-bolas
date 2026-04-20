extends RigidBody2D

var puede_chocar = false

func _ready():
	gravity_scale = 0
	contact_monitor = true
	max_contacts_reported = 4
	body_entered.connect(_on_body_entered)
	await get_tree().create_timer(0.3).timeout
	puede_chocar = true

func _on_body_entered(body):
	if not puede_chocar:
		return
	if body.name == "bola1":
		get_node("/root/Main").vida1 -= 25
	queue_free()
