class_name Player
extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const MAX_JUMPS = 2
const ACCELERATION = 1500
const FRICTION = 2000

var jumps_left = MAX_JUMPS
var can_move = true
var has_key: bool = false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var hurtbox_component: HurtboxComponent = $HurtboxComponent

func _ready() -> void:
	hurtbox_component.damage_taken.connect(_on_damage_taken)
	health_component.entity_died.connect(_on_died)
	GameManager.level_finish.connect(toggle_player_movement)

func _physics_process(delta: float) -> void:
	if !can_move:
		return
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		if jumps_left == MAX_JUMPS:
			jumps_left = MAX_JUMPS - 1
		if velocity.y < 0:
			animated_sprite_2d.play("jump")
		else:
			animated_sprite_2d.play("descend")
	else:
		jumps_left = MAX_JUMPS

	if Input.is_action_just_pressed("jump") and jumps_left > 0:
		velocity.y = JUMP_VELOCITY
		jumps_left -= 1

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = move_toward(
			velocity.x,
			direction * SPEED,
			ACCELERATION * delta
		)
		animated_sprite_2d.flip_h = velocity.x < 0
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * _get_tile_friction() * delta)

	if is_on_floor():
		if velocity.x:
			animated_sprite_2d.play("walk")
		else:
			animated_sprite_2d.play("idle")
	
	move_and_slide()


func _on_damage_taken(damage: int) -> void:
	health_component.take_damage(damage)

func toggle_player_movement():
	can_move = !can_move

func _on_died() -> void:
	# Handle player death animations, effects, and level reset here
	print("Player died")
	GameManager.death_counter += 1
	GameManager.current_level.update_ui()
	GameManager.current_level.reset_objects()
	set_physics_process(false)
	animated_sprite_2d.play("death")
	await animated_sprite_2d.animation_finished
	animated_sprite_2d.play("idle")
	set_physics_process(true)
	global_position = GameManager.last_checkpoint_position

func _get_tile_friction() -> float:
	# Get tilemap
	var tilemap: TileMapLayer = get_tree().get_first_node_in_group("tilemap")
	if not tilemap:
		return 1
	
	# Get tile data under player
	var player_local_pos = tilemap.to_local(global_position)
	var tile := tilemap.local_to_map(player_local_pos) + Vector2i(0, 1)
	var data: TileData = tilemap.get_cell_tile_data(tile)
	
	if data:
		return data.get_custom_data("friction")
	return 1


func win() -> void:
	print("starting victory anim")
	animated_sprite_2d.play("victory_start")
	await animated_sprite_2d.animation_finished
	print("starting victory wiggle")
	animated_sprite_2d.play("victory_wiggle")
