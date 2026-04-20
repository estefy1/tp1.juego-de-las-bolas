extends Node2D

var vida1 = 300
var vida2 = 300
var juego_terminado = false
var timer_bomba = 0.2
var timer_laser = 0.3

const BombaScene = preload("res://bomba.tscn")
const LaserScene = preload("res://laser.tscn")

func _ready():
	print("juego iniciado")
	$bola1.linear_velocity = Vector2(300, 200)
	$bola2.linear_velocity = Vector2(-300, -200)

func _physics_process(delta):
	if juego_terminado:
		return

	$bola1/Label.text = str(vida1)
	$bola2/Label.text = str(vida2)

	var vel1 = $bola1.linear_velocity
	if vel1.length() < 400:
		$bola1.linear_velocity = vel1.normalized() * 400

	var vel2 = $bola2.linear_velocity
	if vel2.length() < 400:
		$bola2.linear_velocity = vel2.normalized() * 400

	timer_bomba -= delta
	if timer_bomba <= 0:
		timer_bomba = 3.0
		var bomba = BombaScene.instantiate()
		add_child(bomba)
		bomba.global_position = $bola1/SpawnPoint.global_position
		var direccion1 = ($bola2.global_position - $bola1.global_position).normalized()
		bomba.linear_velocity = direccion1 * 700

	timer_laser -= delta
	if timer_laser <= 0:
		timer_laser = 3.0
		var laser = LaserScene.instantiate()
		add_child(laser)
		laser.global_position = $bola2/SpawnLaser.global_position
		var direccion2 = ($bola1.global_position - $bola2.global_position).normalized()
		laser.linear_velocity = direccion2 * 800

	if vida1 <= 0:
		$resultado/Label.text = "¡Ganó Bola 2!"
		juego_terminado = true

	if vida2 <= 0:
		$resultado/Label.text = "¡Ganó Bola 1!"
		juego_terminado = true
