extends CharacterBody2D

#variables
var timer = 0
var timer2 = 0
var left_floor = false
var array = []

#constants
var ACCELERATION = 900 
var SPEED = 100
var JUMP_SPEED = 200
var GRAVITY = 10
var IMPULSE = 20
var FORCE = 20
var JUMP_TIME = 0.13

@onready var respawn = global_position
@onready var zone = $Area2D
@onready var pivot = $Pivot
@onready var anim_tree = $AnimationTree
@onready var playback = anim_tree.get("parameters/playback")

func _ready():
	#activate input
	get_tree().get_root().set_disable_input(false)
	#play music
	MusicController.play_music(self)
	#play animation tree
	anim_tree.active = true
	#connects Area2D of imantado
	zone.connect("body_entered", Callable(self, "_on_Area2D_body_entered"))
	zone.connect("body_exited", Callable(self, "_on_Area2D_body_exited"))


func _physics_process(delta):
	#==================================[BASIC CONTROLS]=========================================
	move_and_slide()
	
	#right and left movements
	var move_input = Input.get_axis("move_left", "move_right")
	velocity.x = move_toward(velocity.x, move_input * SPEED, ACCELERATION*delta)
	velocity.y +=  GRAVITY

	#jump with coyoter time and prejump
	if timer > 0:
		timer -= delta/JUMP_TIME
	if Input.is_action_just_pressed("jump"):
		if timer2 > 0:
			velocity.y = -JUMP_SPEED
			timer2 = 0
		timer = 1
	if is_on_floor():
		left_floor = false
		if timer > 0:
			timer = 0
			velocity.y = -JUMP_SPEED
			left_floor = true
	if not is_on_floor():
		timer2 -= delta/JUMP_TIME
	if not(left_floor or is_on_floor()):
		timer2 = 1
		left_floor = true
			
	#=======================================[MAGNETO]===========================================
	var iman = null
	var direction = Vector2()
	var minimo = 10000000
	var numero = 0 
	if array != []:
		for i in range(len(array)):
			var a = global_position
			var b = array[i].global_position
			var iman_texture = array[i].get_node("Iman_tex")
			iman_texture.aura(0)
			if (a-b).length() < minimo:
				minimo = (a-b).length()
				numero = i
		iman = array[numero]
		var iman_texture = iman.get_node("Iman_tex")
		iman_texture.aura(5)
		iman.interact = false

	#$force_particles.emitting = false
	if Input.is_action_pressed("attract"):
		if iman != null:
			#$force_particles.emitting = true
			direction = global_position - iman.position
			direction /= direction.length_squared()
			direction = direction.normalized()
			#$force_particles.process_material.set_direction(Vector3(-direction.x, -direction.y, 0))
			direction *= FORCE
			velocity -= direction
			iman.velocity += direction
			iman.interact = true

	if Input.is_action_pressed("push"):
		if iman != null:
			#$force_particles.emitting = true
			direction = global_position - iman.position
			direction /= direction.length_squared()
			direction = direction.normalized()
			#$force_particles.process_material.set_direction(Vector3(-direction.x, -direction.y, 0))
			direction *= FORCE
			velocity += direction
			iman.velocity -= direction
			iman.interact = true
	#==========================================[COLLISION]=========================================
	#colitions with Imantado after calling move_and_slide()
	for index in get_slide_collision_count():
		var collision = get_slide_collision(index)
		var collider = collision.get_collider()
		if collider != null and collider.is_in_group("imantado"):
			var difference = collider.global_position.y - global_position.y
			if difference > 7 + collider.height and collider.velocity.y < 400:
				collider.push(-collision.get_normal() * velocity.length(), "y")
		
	
	#========================================[ANIMATIONS]=======================================
	#change pivot when moving in one direction
	if Input.is_action_pressed("move_right") and not Input.is_action_pressed("move_left"):
		pivot.scale.x = 1
	if Input.is_action_pressed("move_left") and not Input.is_action_pressed("move_right"):
		pivot.scale.x = -1

	if is_on_floor():
		if abs(velocity.x)>25:
			playback.travel("run")
		else:
			playback.travel("idle")
	else:
		if velocity.y < 0:
			playback.travel("jump")
		else:
			playback.travel("fall")

#========================================[IMANTADO SIGNALS]=======================================
#if entered imantado append
func _on_Area2D_body_entered(body: Node):
	array.append(body)

#if exited imantado erase
func _on_Area2D_body_exited(body: Node):
	var icon2 = body.get_node("Iman_tex")
	icon2.aura(0)
	array.erase(body)

func push(vector, t):
	if t=="x":
		velocity.x += vector.x
	if t=="y":
		velocity.y += vector.y
	if t=="xy":
		velocity += vector

#==============================[SCENE TRANSITIONS]==========================================
func spike():
	get_tree().get_root().set_disable_input(true)
	dead()
	$dead.emitting = true
	pivot.hide()
	$Area2D.hide()
	await get_tree().create_timer(1.0).timeout
	SceneTransition.reload_current_scene()
	
func restart():
	get_tree().get_root().set_disable_input(true)
	SceneTransition.reload_current_scene()
	
#===============================[AUXILIAR FUNCTIONS]====================================
func next_level():
	$CanvasLayer/PauseMenu.completed()
	
func dead():
	set_physics_process(false)
	anim_tree.active = false
