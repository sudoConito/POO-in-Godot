extends Personaje
@onready var detector: RayCast2D = $detector
@onready var jugador: Personaje = $"../jugador"
@onready var timer: Timer = $Timer
var direccion:int=1
func _ready():
	vida = 50
	dano = 10
	velocidad=100
func _process(delta: float) -> void:
	if is_on_floor():
		if detector.is_colliding():
			cambiar_direccion()
	velocity.x = direccion * velocidad
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
func cambiar_direccion() -> void:
	direccion *= -1
	detector.scale*=-1


func _on_area_2d_body_entered(body: Node2D) -> void:
	atacar(jugador)
	timer.start()
func _on_area_2d_body_exited(body: Node2D) -> void:
	timer.stop()

func _on_timer_timeout() -> void:
	atacar(jugador)
