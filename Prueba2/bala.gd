extends Area2D

var speed = 1000
var dir = 1 # 1 = derecha, -1 = izquierda

func _process(delta: float) -> void:
	position.x += speed * dir * delta

func _on_timer_timeout() -> void:
	queue_free()
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigo"):
		var player := get_tree().get_first_node_in_group("jugador")
		#if player != null and player.has_method("atacar"):
		player.atacar(body) # Pasa el enemigo que realmente chocó
		queue_free() # Elimina la bala tras golpear
		
