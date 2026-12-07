extends CharacterBody2D

const GRAVITY_FORCE = 1550.0      # Tarikan gravitasi lembut agar tidak cepat liar
const MAX_FALL_SPEED = 460.0      # Batas kecepatan maksimum (diturunkan agar mudah "direm" di udara)
const FLOOR_LAUNCH_BOOST = 180.0  # Dorongan awal ringan saat lepas landas dari lantai/langit-langit
var gravity_direction = 1

func _ready():
	$AnimatedSprite2D.play("run")
	
func _physics_process(delta):
	# 1. Gravitasi bekerja secara akumulatif melawan momentum lama (menciptakan efek delay/inersia alami di udara)
	velocity.y += GRAVITY_FORCE * gravity_direction * delta
	velocity.y = clamp(velocity.y, -MAX_FALL_SPEED, MAX_FALL_SPEED)
	
	# 2. Input tombol Spasi
	if Input.is_action_just_pressed("ui_accept"):
		balik_gravitasi()
		
	# 3. Transisi flip & kemiringan mengikuti arah vektor kecepatan (bukan langsung kaku saat klik)
	scale.y = lerp(scale.y, float(gravity_direction), 14.0 * delta)
	var target_tilt = clamp(velocity.y * 0.00055, -0.35, 0.35)
	rotation = lerp(rotation, target_tilt, 10.0 * delta)
			
	move_and_slide()
	
	var skala_normal = Vector2(0.12, 0.12) # Sesuaikan dengan angka Scale AnimatedSprite2D milikmu saat ini
	var skala_lompat = Vector2(0.24, 0.24) # Naikkan angkanya (misal 2x lipat) sampai tinggi tubuhnya sama

	if is_on_floor() or is_on_ceiling():
		if $AnimatedSprite2D.animation != "run":
			$AnimatedSprite2D.play("run")
		$AnimatedSprite2D.scale = skala_normal
	else:
		if $AnimatedSprite2D.animation != "jump":
			$AnimatedSprite2D.play("jump")
		$AnimatedSprite2D.scale = skala_lompat

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		balik_gravitasi()

func balik_gravitasi():
	gravity_direction *= -1
	
	# Jika sedang menapak di lantai/langit-langit (kecepatan 0), beri dorongan awal ringan agar langsung terangkat.
	# Jika sedang melayang di udara, JANGAN potong velocity.y agar sisa momentum lama menciptakan efek melayang/delay!
	if is_on_floor() or is_on_ceiling():
		velocity.y = FLOOR_LAUNCH_BOOST * gravity_direction
