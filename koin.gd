extends Area2D

var kecepatan = 400.0

func _process(delta):
	position.x -= kecepatan * delta
	rotation += 3.0 * delta
	if position.x < -100:
		queue_free()

func _on_body_entered(body):
	if body.name == "Player":
		get_tree().call_group("game_manager", "tambah_koin", 1)
		queue_free()
