extends Node2D
@export var _sprite:Sprite2D
@export var upgrade:Upgrade_Resource
var _texture:Texture2D
var pickup_reach_buff:float
var pierce_buff:int
var damage_buff:int
var cooldown_buff:float
var speed_buff:float
var projectile_amount_buff:int
var projectile_speed_buff:float
var projectile_bounce_buff:bool
var projectile_home_buff:bool
var projectile_split_buff:bool
var projectile_split_amount_buff:int
var projectile_grow_buff:bool
var projectile_grow_speed_buff:float
var projectile_explode_buff
var projectile_explode_size_buff
var projectile_explode_damage_buff
var health_buff:int
var cost:int
# Called when the node enters the scene tree for the first time.
func _enter_tree()-> void:
	#_texture = upgrade.texture
	pickup_reach_buff = upgrade.pickup_reach_buff
	pierce_buff = upgrade.pierce_buff
	damage_buff = upgrade.damage_buff
	cooldown_buff = upgrade.cooldown_buff
	speed_buff = upgrade.speed_buff
	projectile_amount_buff = upgrade.speed_buff
	projectile_speed_buff = upgrade.projectile_speed_buff
	projectile_bounce_buff = upgrade.projectile_bounce
	projectile_home_buff = upgrade.projectile_home
	health_buff = upgrade.health_buff
	projectile_split_amount_buff = upgrade.projectile_split
	projectile_split_buff = upgrade.projectile_split_amount
	projectile_grow_buff = upgrade.projectile_grow
	projectile_grow_speed_buff = upgrade.projectile_grow_speed
	projectile_explode_buff = upgrade.projectile_explode
	projectile_explode_size_buff = upgrade.projectile_explode_size
	projectile_explode_damage_buff = upgrade.projectile_explode_damage
	cost = upgrade.cost
	_sprite.texture = upgrade.texture

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	round(cost)


func _is_relic():
	return true
