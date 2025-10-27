extends CharacterBody2D

# Define la velocidad de movimiento del jugador.
# Puedes ajustar este valor en el Inspector.
@export var SPEED: float = 150.0

# Obtenemos una referencia al nodo AnimatedSprite2D.
# ¡Asegúrate de que tu nodo de animación se llame "AnimatedSprite2D"!
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# 1. Obtener la dirección de entrada
	# Esto usa las acciones "move_left", "move_right", etc. que configuraste.
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	# 2. Asignar velocidad
	# Usamos normalize() para que el movimiento diagonal no sea más rápido
	velocity = direction.normalized() * SPEED
	
	# 3. Mover al personaje
	# Esta función mueve el CharacterBody2D y maneja colisiones
	move_and_slide()
	
	# 4. Actualizar animaciones y dirección del sprite
	update_animation()

# Esta función actualiza la animación y hacia dónde mira el sprite
func update_animation() -> void:
	if velocity.length() > 0:
		# El personaje se está moviendo
		animated_sprite.play("walk") # Asegúrate de tener una animación llamada "walk"
		
		# Voltear el sprite basado en la dirección horizontal
		# Si la velocidad en X es negativa (izquierda), flip_h = true
		# Si la velocidad en X es positiva (derecha), flip_h = false
		if velocity.x < 0:
			animated_sprite.flip_h = true
		elif velocity.x > 0:
			animated_sprite.flip_h = false
	else:
		# El personaje está quieto
		animated_sprite.play("idle") # Asegúrate de tener una animación llamada "idle"
