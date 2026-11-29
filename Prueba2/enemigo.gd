extends Personaje1

func _ready() -> void:
	vida = 10
	danio = 1

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador"):
		if body.has_method("recibir_empuje"):
			body.recibir_empuje(global_position)
		atacar(body)
