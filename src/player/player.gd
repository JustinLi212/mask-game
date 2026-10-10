class_name Player
extends CharacterBody2D


const SPEED = 250.0
const JUMP_VELOCITY = -400.0
const MAX_JUMPS = 2

var jumps_left = MAX_JUMPS

@onready var health_component: HealthComponent = $HealthComponent
@onready var hurtbox_component: HurtboxComponent = $HurtboxComponent

func _ready() -> void:
	hurtbox_component.damage_taken.connect(_on_damage_taken)
	health_component.entity_died.connect(_on_died)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jumps_left = MAX_JUMPS

	if Input.is_action_just_pressed("jump") and jumps_left > 0:
		velocity.y = JUMP_VELOCITY
		jumps_left -= 1

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_damage_taken(damage: int) -> void:
	health_component.take_damage(damage)


func _on_died() -> void:
	# Handle player death animations, effects, and level reset here
	print("Player died")
	GameManager.death_counter += 1
	get_tree().reload_current_scene.call_deferred()
