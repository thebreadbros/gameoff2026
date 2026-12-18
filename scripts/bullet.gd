extends CharacterBody2D

@onready var _lifetime_timer = $Timer
@onready var homing_area = $HomingArea
var explosion_area = preload("res://scenes/explosion_area.tscn")

var bullet = preload("res://scenes/bullet.tscn")

var speed :float
var dir:Vector2
var pierce = 1
var pierce_left = 1
var spawnrot:float
var spawnpos:Vector2
var damage:float
var lifetime:float
var projectile_bounce = false
var projectile_home = false
var _is_homing = false
var home_dir = Vector2.ZERO
var _velocity = Vector2.ZERO
var projectile_split = false
var splits_left = 0
var projectile_grow = true
var projectile_grow_speed = 0.01
var projectile_explode = false
var projectile_explode_damage
var projectile_explode_size
var target:Node = null
var collision

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = spawnpos
	global_rotation_degrees = spawnrot
	dir =get_global_mouse_position()
	_lifetime_timer.start(lifetime)
	pierce_left = pierce
	look_at(dir)
	rotation_degrees += spawnrot
	$Area2D/CollisionShape2D.disabled = true
	await get_tree().create_timer(0.05)
	$Area2D/CollisionShape2D.disabled = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if projectile_grow:
		scale.x += projectile_grow_speed
		scale.y += projectile_grow_speed
func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta
	if pierce_left <= 0:
		if projectile_explode == true:
			explosion_area.disabled = false
			pass
		queue_free()
	if target:
		look_at(target.global_position)
		
	move_and_slide()


func _on_timer_timeout() -> void:
	queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		pass
	if area.is_in_group("enemy"):
		if projectile_explode == true:
			var new_explosion = explosion_area.instantiate()
			new_explosion.global_position = global_position
			new_explosion.projectile_explode_damage = projectile_explode_damage
			new_explosion.projectile_explode_size = projectile_explode_size
			Global.enemy_scene.add_child(new_explosion)

		if projectile_bounce == true:
			dir = dir.bounce(area.position)
			homing_area.set_collision_layer_value(1,false)
			homing_area.set_collision_mask_value(1,false)
			look_at(dir)
			if projectile_split != true:
				await get_tree().create_timer(0.1).timeout
				homing_area.set_collision_layer_value(1,true)
				homing_area.set_collision_mask_value(1,true)
		if projectile_split == true and splits_left >1:
			
			var new_bullet = bullet.instantiate()
			new_bullet.spawnpos = global_position
			new_bullet.spawnrot = (rotation_degrees + 15)
			new_bullet.speed = speed / 2
			new_bullet.splits_left = splits_left - 1
			new_bullet.pierce = pierce - 1
			new_bullet.projectile_bounce = projectile_bounce
			new_bullet.projectile_home = projectile_home
			new_bullet.projectile_split = true
			new_bullet.lifetime = lifetime/2
			new_bullet.scale = scale/2
			new_bullet.projectile_grow = projectile_grow
			new_bullet.projectile_grow_speed = projectile_grow_speed
			Global.enemy_scene.add_child(new_bullet)
			var new_bullet2 = bullet.instantiate()
			new_bullet2.spawnpos = global_position
			new_bullet2.spawnrot = (rotation_degrees - 15)
			new_bullet2.speed = speed / 2
			new_bullet2.splits_left = splits_left - 1
			new_bullet2.pierce = pierce - 1
			new_bullet2.projectile_bounce = projectile_bounce
			new_bullet2.projectile_home = projectile_home
			new_bullet2.projectile_split = true
			new_bullet2.lifetime = lifetime/2
			new_bullet2.scale = scale/2
			new_bullet2.projectile_grow = projectile_grow
			new_bullet2.projectile_grow_speed = projectile_grow_speed
			Global.enemy_scene.add_child(new_bullet2)
		if area:
			area.owner.current_health -= ceil(Global.Player.weapon.damage * scale.x)
			area.owner._anim_player.stop()
			area.owner.hit = true
			pierce_left -=1
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and body == self:
		pass
	else:
		if projectile_bounce == true:
			dir = dir.bounce(body.position)
			look_at(dir)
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




func _on_area_2d_2_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		if projectile_home == true:
			target = area


func _on_area_2d_2_area_exited(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		target = null
