extends Personaje

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var enemigo: Personaje = $"../enemigo"

func _ready():
	vida = 100
	dano = 20
	velocidad = 400

func _physics_process(delta):
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * velocidad
	else:
		velocity.x = move_toward(velocity.x, 0, velocidad)
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = -500
	if Input.is_action_just_pressed("ui_accept"):
		animation_player.play("atacando")
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()

func _on_espada_body_entered(body: Node2D) -> void:
		atacar(enemigo)
