extends Node
var Player
var enemy_scene
var player_class
var current_wave

var exp = 0.0
var level = 0

var money = 0

var projectile_scene:PackedScene
var starting_weapon
var projectile_bounce
var projectile_home
var projectile_split
var projectile_split_amount
var projectile_grow:bool
var projectile_grow_speed = 0
var can_attack = true
var is_attacking = false
var weapon_name:String
var damage = 0
var pierce:int
var cooldown:float
var speed:float
var bullet_speed:float
var projectile_amount:int
var projectile_spread:float
var projectile_lifetime:float
var weapon_type
var subclass
var max_health:float
var dash_speed:float
