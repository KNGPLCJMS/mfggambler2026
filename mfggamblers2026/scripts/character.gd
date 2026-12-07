extends CharacterBody2D

@export var speed: float = 800.0
@export var sprint_speed: float = 1400.0
@export var dash_speed: float = 2400.0
@export var dash_duration: float = 0.15
@export var dash_cooldown: float = 0.15

var facing_direction := Vector2.RIGHT
var is_dashing := false
var dash_requested := false
var dash_timer := 0.0
var cooldown_timer := 0.0

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed and not event.echo and event.physical_keycode == KEY_SPACE:
			dash_requested = true

func _physics_process(delta: float) -> void:
	if get_meta("canmove"):
		cooldown_timer = maxf(cooldown_timer - delta, 0.0)

		var direction := Vector2.ZERO

		if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
			direction.x -= 1.0
		if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
			direction.x += 1.0
		if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
			direction.y -= 1.0
		if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
			direction.y += 1.0

		direction = direction.normalized()

		if direction != Vector2.ZERO:
			facing_direction = direction

		if dash_requested and not is_dashing and cooldown_timer <= 0.0:
			is_dashing = true
			dash_timer = dash_duration
			cooldown_timer = dash_cooldown

		dash_requested = false

		if is_dashing:
			velocity = facing_direction * dash_speed
			dash_timer -= delta
			if dash_timer <= 0.0:
				is_dashing = false
		else:
			var current_speed := sprint_speed if Input.is_key_pressed(KEY_SHIFT) else speed
			velocity = direction * current_speed

		move_and_slide()
