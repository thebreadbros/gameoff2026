extends CharacterBody2D

@onready var _lifetime_timer = $Timer

var speed :float
var dir:Vector2
var pierce = 1
var pierce_left = 1
var spawnrot:float
var spawnpos:Vector2
var damage:float
var lifetime:float

var collision

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = spawnpos
	global_rotation_degrees = spawnrot
	dir = get_global_mouse_position()
	_lifetime_timer.start(lifetime)
	pierce_left = pierce

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _physics_process(delta: float) -> void:
	#dir.x *= 100000000000.0
	#dir.y *= 100000000000.0
	look_at(dir)
	position += transform.x * speed * delta
	if pierce_left <= 0:
		queue_free()


# Reflect velocity using the collision normal


func _on_timer_timeout() -> void:
	queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		pass
	if area.is_in_group("enemy"):
		if area.owner.defense <= Global.Player.weapon.damage:
			area.owner.current_health -= Global.Player.weapon.damage - area.owner.defense
			#collision = move_and_collide(velocity)
			#dir = dir.bounce(collision.get_normal())
		else:
			area.owner.current_health -= 1
		area.owner._anim_player.stop()
		area.owner.hit = true
		pierce_left -=1
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and body == self:
		pass
	else:
		dir = dir.bounce(body.position)
		dir.x *= 100000000000.0
		dir.y *= 100000000000.0
	#dir = dir.bounce(body.global_position)
	#if body.is_in_group("player"):
		#return
	#if body.is_in_group("enemy"):
		#if body.defense <= Global.Player.weapon.damage:
			#body.current_health -= Global.Player.weapon.damage - body.defense
		#else:
			#body.current_health -= 1
		##body._anim_player.stop()
		#body.hit = true
		#pierce_left -=1
	pass
