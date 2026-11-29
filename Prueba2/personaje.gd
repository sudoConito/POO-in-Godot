class_name Personaje1
extends CharacterBody2D

var vida:int
var danio:int
var velocidad:int
var velocidad_salto:int
var objetivo=null
var mana:int
func atacar(objetivo):
	objetivo.recibir_danio(danio)
func recibir_danio(cantidad_danio):
	vida-=cantidad_danio
	print(name," vida: ",vida)
	if vida<=0:
		queue_free()
func usar_mana(costo: int) -> bool:
	if mana < costo:
		return false # No alcanza el maná (por ejemplo, si está en 0 o en 4 para disparar)
	mana = max(mana - costo, 0)
	return true
func _on_timer_2_timeout() -> void:
	mana=min(mana+5,30)
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
