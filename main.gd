extends Node2D

@export var rintangan_scene: PackedScene
@export var koin_scene: PackedScene
@export var alert_scene: PackedScene

var skor_koin = 0
var waktu_bermain = 0.0
var is_game_over = false

func _ready():
	add_to_group("game_manager")
	get_window().title = "Paper Flip Kingdom"
	$CanvasLayer/GameOverLabel.visible = false
	$CanvasLayer/KotakSkor2.visible = false
	$CanvasLayer/SkorLabel.text = "Koin: 0"

func _process(delta):
	if not is_game_over:
		waktu_bermain += delta
		
		# Hitung kecepatan berjalan saat ini agar selaras dengan kecepatan rintangan
		var kecepatan_saat_ini = 400.0 + (waktu_bermain * 7.0)
		
		# Gerakkan 2 layer background dengan kecepatan berbeda (Efek Parallax 2.5D)
		$Parallax2D.scroll_offset.x -= (kecepatan_saat_ini * 0.08) * delta
		$ParallaxMid.scroll_offset.x -= (kecepatan_saat_ini * 0.35) * delta
	else:
		if Input.is_key_pressed(KEY_R):
			get_tree().paused = false
			get_tree().reload_current_scene()
			
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().paused = false
		get_tree().change_scene_to_file("res://main_menu.tscn")

func tambah_koin(jumlah):
	skor_koin += jumlah
	$CanvasLayer/SkorLabel.text = "Koin: " + str(skor_koin)

func _on_spawn_timer_timeout():
	if is_game_over or rintangan_scene == null or koin_scene == null:
		return
		
	var kecepatan_saat_ini = 400.0 + (waktu_bermain * 7.0)
	var tipe_rintangan = randi_range(1, 4) # Pilih acak 1 sampai 4 variasi rintangan!
	var posisi_y_rintangan = 525
	
# Tentukan posisi Y berdasarkan variasi rintangan agar menempel di lantai & langit-langit
	if tipe_rintangan == 1:
		# Duri Standar: menempel di langit-langit (75) atau lantai (572)
		posisi_y_rintangan = [75, 572].pick_random()
	elif tipe_rintangan == 2:
		# Deretan Duri Panjang: menempel rapat di langit-langit (72) atau lantai (575)
		posisi_y_rintangan = [72, 575].pick_random()
	elif tipe_rintangan == 3:
		# Spinning Spikes: hanya spawn di tengah arena!
		posisi_y_rintangan = 320
	elif tipe_rintangan == 4:
		# Misil Pesawat Kertas: jalur lari atas (95), tengah (320), atau bawah (550)
		posisi_y_rintangan = [95, 320, 550].pick_random()
		
	# 1. Munculkan Rintangan (Khusus Tipe 4 / Misil, tampilkan Alert 1.2 detik dulu!)
	if tipe_rintangan == 4:
		luncurkan_misil_dengan_alert(posisi_y_rintangan, kecepatan_saat_ini)
	else:
		var rintangan_baru = rintangan_scene.instantiate()
		rintangan_baru.position = Vector2(1280, posisi_y_rintangan)
		rintangan_baru.atur_variasi(tipe_rintangan, kecepatan_saat_ini)
		add_child(rintangan_baru)
	
	# 2. Munculkan Pola Koin di ruang aman setelah rintangan
	var pola = randi_range(1, 3)
	spawn_pola_koin(pola, 1460, kecepatan_saat_ini, posisi_y_rintangan)
	
	# Percepat jeda spawn secara bertahap (batas tercepat 1.35 detik agar pola koin panjang tidak tertabrak)
	$SpawnTimer.wait_time = max(1.35, 1.95 - (waktu_bermain * 0.01))

func spawn_pola_koin(tipe_pola: int, start_x: float, speed: float, y_rintangan: int):
	var posisi_koin: Array[Vector2] = []
	
	if tipe_pola == 1:
		# POLA 1: Panah Besar & Solid (13 koin) — Sangat jelas menunjuk ke atas (-1) atau ke bawah (1)
		var arah = -1 if y_rintangan > 320 else 1
		var pusat_y = 320.0
		
		# Batang tengah panah (vertikal 5 koin)
		for baris in range(-2, 3):
			posisi_koin.append(Vector2(110, pusat_y + (baris * 38.0)))
			
		# Kepala panah segitiga besar yang mengarah ke atas/bawah
		posisi_koin.append(Vector2(30, pusat_y))
		posisi_koin.append(Vector2(70, pusat_y + (38.0 * arah)))
		posisi_koin.append(Vector2(150, pusat_y + (38.0 * arah)))
		posisi_koin.append(Vector2(190, pusat_y))
		
		# Sayap luar panah agar siluet panahnya langsung terbaca dari jauh
		posisi_koin.append(Vector2(0, pusat_y - (38.0 * arah)))
		posisi_koin.append(Vector2(220, pusat_y - (38.0 * arah)))
		
	elif tipe_pola == 2:
		# POLA 2: Gelombang Sinus Panjang & Rapat (14 koin, 1.5 siklus penuh naik-turun)
		# Jarak antar koin rapat (38 px) dengan amplitudo 185 px (menyentuh jalur atas & bawah)
		for i in range(14):
			var x_offset = i * 38.0
			var y_pos = 320.0 + sin(i * 0.55) * 185.0
			posisi_koin.append(Vector2(x_offset, y_pos))
			
	else:
		# POLA 3: Dua Baris Koin Sejajar (Atas atau Bawah) — Sangat memuaskan saat disapu lurus
		var target_y = 105.0 if y_rintangan >= 320 else 545.0
		var baris_kedua = 145.0 if y_rintangan >= 320 else 505.0
		for i in range(7):
			posisi_koin.append(Vector2(i * 42.0, target_y))
			posisi_koin.append(Vector2(i * 42.0, baris_kedua))
			
	# Cetak semua koin berdasarkan koordinat pola di atas
	for pos in posisi_koin:
		var koin_baru = koin_scene.instantiate()
		koin_baru.position = Vector2(start_x + pos.x, pos.y)
		koin_baru.kecepatan = speed
		add_child(koin_baru)

func luncurkan_misil_dengan_alert(pos_y: float, speed: float):
	# Munculkan tanda seru merah berkedip di tepi dalam kanan layar (lebar default Godot = 1152)
	if alert_scene != null:
		var alert_baru = alert_scene.instantiate()
		alert_baru.position = Vector2(1100, pos_y)
		alert_baru.z_index = 10
		add_child(alert_baru)
	
	# Tunggu 1.2 detik agar pemain bersiap menghindar
	await get_tree().create_timer(1.2, false).timeout
	
	# Pastikan game belum Game Over saat timer selesai
	if is_game_over or rintangan_scene == null:
		return
		
	# Tembakkan misil cepat!
	var misil = rintangan_scene.instantiate()
	misil.position = Vector2(1200, pos_y)
	misil.atur_variasi(4, speed)
	add_child(misil)

func game_over():
	if is_game_over:
		return
	is_game_over = true
	$SpawnTimer.stop()
	$CanvasLayer/GameOverLabel.visible = true
	$CanvasLayer/KotakSkor2.visible = true
	get_tree().paused = true
