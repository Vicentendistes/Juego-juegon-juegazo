extends CharacterBody2D

class_name Imantado

@onready var collision_shape_2d = $CollisionShape2D
@onready var respawn = global_position
@onready var dust = $Pivot/Dust
@onready var pivot = $Pivot


@onready var shape_dimentions = collision_shape_2d.shape.get_size()
@onready var width = shape_dimentions.x * self.scale.x
@onready var height = shape_dimentions.y * self.scale.y
@onready var ACCELERATION = 300*self.scale.x * self.scale.y + 200
@onready var interact = false

var vel = Vector2()
var IMPULSE = 40
var GRAVITY = 10


func _physics_process(delta):
	#move and slide
	set_velocity(vel)
	set_up_direction(Vector2.UP)
	move_and_slide()
	vel = vel
	
	#more drag when not interacting or when is on floor
	if not interact:
		vel.x = move_toward(vel.x, 0, ACCELERATION*delta)
	else:
		if is_on_floor():
			vel.x = move_toward(vel.x, 0, ACCELERATION*delta)
		else:
			vel.x = move_toward(vel.x, 0, ACCELERATION*0.5*delta)
	
	#dust particles emitting conditions
	if is_on_floor() and abs(vel.x)>50:
		if vel.x>0:
			pivot.scale.x = 1
		else:
			pivot.scale.x = -1
		dust.emitting = true
	else:
		dust.emitting = false 
			
	#solve multiples player hits from above
	if vel.y < 500:
		vel.y +=  GRAVITY
		
	#collitions
	for index in get_slide_collision_count():
		var collision = get_slide_collision(index)
		if collision.get_collider().is_in_group("Player"):
			var difference = global_position - collision.get_collider().global_position
			#print(difference)
			if difference.y < -7:
				#print("choque")
				collision.get_collider().push(-difference.normalized() * IMPULSE, "x")
				push(difference.normalized() * (IMPULSE+20), "x")
				
		if collision.get_collider().is_in_group("imantado"):
			var difference = global_position - collision.get_collider().global_position
			collision.get_collider().push(-difference.normalized() * IMPULSE, "x")
	
#auxiliar function collitions
func push(vector, t):
	if t=="x":
		vel.x += vector.x
	if t=="y":
		vel.y += vector.y
	if t=="xy":
		vel += vector
		

	
