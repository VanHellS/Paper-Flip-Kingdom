extends Node2D

var waktu_hidup = 1.2 # Durasi peringatan sebelum misil ditembakkan (detik)
var berkedip = 0.0

func _process(delta):
	berkedip += delta * 18.0
	# Efek berkedip cepat (kelip-kelip) agar menarik perhatian pemain
	modulate.a = 1.0 if sin(berkedip) > 0 else 0.25
	
	waktu_hidup -= delta
	if waktu_hidup <= 0.0:
		queue_free()
