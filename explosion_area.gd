extends Area2D
@onready var particle_emitter = $GPUParticles2D

var projectile_explode_damage
var projectile_explode_size
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale.x = projectile_explode_size
	scale.y = projectile_explode_size
	particle_emitter.emitting = true
	await get_tree().create_timer(0.05).timeout
	$CollisionShape2D.disabled = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy") or area.is_in_group("enemy_hitbox"):
		area.owner.current_health -= projectile_explode_damage
		area.owner._anim_player.stop()
		area.owner.hit = true
