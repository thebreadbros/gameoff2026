extends Node
var Player
var enemy_scene
var player_class
var current_wave
var difficulty
var can_finish_wave = true

var exp = 0.0
var level = 0

var money = 0

var projectile_scene:PackedScene
var starting_weapon = null
var projectile_bounce = false
var projectile_home = false
var projectile_split = false
var projectile_split_amount = 0
var projectile_grow:bool = false
var projectile_grow_speed = 0
var projectile_explode = false
var projectile_explode_damage = 0
var projectile_explode_size = 0
var can_attack = true
var is_attacking = false
var weapon_name:String
var damage = 0
var pierce:int = 0
var cooldown:float = 1
var speed:float = 0
var bullet_speed:float = 0
var projectile_amount:int = 0
var projectile_spread:float = 0
var projectile_lifetime:float = 0
var weapon_type
var subclass
var max_health:float = 0
var dash_speed:float = 0
