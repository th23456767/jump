extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
 

#get the gravity from project settings to be synced with highly mode
var gravity =  ProjectSettings.get_setting("physics/2d/default_gravity")

func get_input():
	var input_dir = Input.get_vector("left", "right", "up", "down")
	velocity = input_dir * SPEED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	


	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	get
	move_and_slide()
