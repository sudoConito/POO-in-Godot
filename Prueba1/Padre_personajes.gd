class_name Personaje
extends CharacterBody2D

var vida:int
var dano:int
var velocidad:int
var mana:int
var estamina:int
var objetivo = null

func recibir_dano(cantidad):
	vida -= cantidad
	print(name, " vida: ", vida)
	if vida <= 0:
		morir()
func atacar(objetivo):
	#if objetivo != null:
	objetivo.recibir_dano(dano)
func morir():
	queue_free()
