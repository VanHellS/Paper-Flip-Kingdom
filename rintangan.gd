extends Area2D

var kecepatan = 400.0
var kecepatan_putar = 0.0  # 0 = diam, >0 = berputar seperti baling-baling (Transformasi Rotasi)

# Muat tekstur gambar di awal agar ringan saat permainan berjalan
var tex_duri = preload("res://trap_crayon_spikes.png.png")
var tex_pesawat = preload("res://missile_paper_dart.png.png")

func _process(delta):
	# 1. Translasi horizontal (bergerak ke kiri)
	position.x -= kecepatan * delta
	
	# 2. Rotasi 2D (jika rintangan ini bertipe Spinning)
	if kecepatan_putar != 0.0:
		rotation += kecepatan_putar * delta
	
	# Hapus jika sudah keluar layar kiri
	if position.x < -200:
		queue_free()

func _on_body_entered(body):
	if body.name == "Player":
		get_tree().call_group("game_manager", "game_over")

# Fungsi untuk mengatur variasi bentuk rintangan saat diciptakan
func atur_variasi(tipe: int, speed_dasar: float):
	# Reset tampilan ke duri standar sebelum mengatur tipe
	$Sprite2D.texture = tex_duri
	$Sprite2D.flip_v = false
	rotation_degrees = 0
	kecepatan_putar = 0.0

	if tipe == 1:
		# TIPE 1: Duri Krayon Standar
		scale = Vector2(1.0, 1.1)
		kecepatan = speed_dasar
	elif tipe == 2:
		# TIPE 2: Deretan Duri Panjang (memblokir jalur lebih lebar di lantai/langit-langit)
		scale = Vector2(1.6, 1.0)
		kecepatan = speed_dasar
	elif tipe == 3:
		# TIPE 3: Spinning Spikes (Jebakan duri yang berputar di udara!)
		scale = Vector2(1.1, 1.1)
		kecepatan = speed_dasar * 0.9
		kecepatan_putar = 2.8
	elif tipe == 4:
		# TIPE 4: Misil Pesawat Kertas (Melesat lurus ke kiri 1.85x lebih cepat!)
		$Sprite2D.texture = tex_pesawat
		scale = Vector2(1.0, 1.0)
		rotation_degrees = 0 # Tetap 0 karena gambar pesawat sudah menghadap ke kiri
		kecepatan = speed_dasar * 1.85

	# Otomatis balik gambar duri jika posisi rintangan berada di bagian atas layar (langit-langit)
	# (Sesuaikan angka 324 jika tinggi layar proyekmu bukan 648 px)
	if tipe != 4 and position.y < 324:
		$Sprite2D.flip_v = true
