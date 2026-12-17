extends CharacterBody2D

var canDJ = false
var doubleJumped = false
var jumpHold = false
const SPEED = 160.0
const JUMP_VELOCITY = -300.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	print(velocity)
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		canDJ = false
		doubleJumped = false

	# Handle jump.
	if Input.is_key_label_pressed(KEY_SPACE):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
			canDJ = true
		##else:
			##if canDJ and not doubleJumped and velocity.y >= -200:
			##	velocity.y = JUMP_VELOCITY
			##	doubleJumped = true

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.is_key_label_pressed(KEY_A)
	var moveRight := Input.is_key_label_pressed(KEY_D)

	if direction:
		velocity.x = -SPEED
		transform.x = Vector2(-1, 0.0)
	elif moveRight:
		velocity.x = SPEED
		transform.x = Vector2(1, 0.0)
	else:
		velocity.x = 0 ##move_toward(velocity.x, 0, SPEED)
		scale.x = 1
	move_and_slide()
	
func _input(ev):
	if Input.is_action_just_pressed("Jump"):
		if not is_on_floor():
			if canDJ and not doubleJumped and velocity.y >= -200:
				velocity.y = JUMP_VELOCITY
				doubleJumped = true
				jumpHold = true
			elif Input.is_action_just_released("Jump"):
				jumpHold = false
