extends Personaje1

@onready var vida_slider: HSlider = $CanvasLayer/Control/vidaSlider
@onready var mana_slider: HSlider = $CanvasLayer/Control/manaSlider
@onready var marker_2d: Marker2D = $Marker2D
@export var bala: PackedScene

var direccion_bala: int = 1
var doble_salto: int = 2
var tiempo_empuje: float = 0.0 # Evita que tus teclas frenen el empujón al instante

func _ready() -> void:
	mana = 30
	vida = 3
	danio = 1
	velocidad = 300
	velocidad_salto = -600

func _process(delta: float) -> void:
	vida_slider.value = vida
	mana_slider.value = mana

	# Salto y doble salto
	if is_on_floor():
		doble_salto = 2
	if Input.is_action_just_pressed("saltar") and doble_salto > 0:
		velocity.y = velocidad_salto
		doble_salto -= 1

	# Si te acaban de empujar, dejamos volar al personaje un instante
	if tiempo_empuje > 0:
		tiempo_empuje -= delta
	else:
		# Movimiento normal
		var direction := Input.get_axis("izquierda", "derecha")
		if direction != 0:
			velocity.x = direction * velocidad
			direccion_bala = int(direction)
		else:
			velocity.x = move_toward(velocity.x, 0, velocidad)

		# Sprint
		if Input.is_action_just_pressed("sprint"):
			if usar_mana(10):
				position.x += direccion_bala * 200

	# Disparo
	if Input.is_action_just_pressed("disparar"):
		if usar_mana(5): # Dispara de una vez al apretar
			disparo()
		$TiempoEntreDisparos.start()
	if Input.is_action_just_released("disparar"):
		$TiempoEntreDisparos.stop()

func recibir_empuje(pos_enemigo: Vector2) -> void:
	# Si el enemigo está a la derecha, empuja a la izquierda (-1); si no, a la derecha (1)
	var dir_contraria := -1 if pos_enemigo.x > global_position.x else 1
	velocity.x = dir_contraria * 400
	velocity.y = -300
	tiempo_empuje = 0.5 # Durante 0.2s se siente el empujón

func disparo() -> void:
	var bala_lanzada = bala.instantiate()
	get_tree().current_scene.add_child(bala_lanzada)
	bala_lanzada.global_position = marker_2d.global_position
	bala_lanzada.dir = direccion_bala

func _on_timer_timeout() -> void:
	if usar_mana(5):
		disparo()
