extends Node
var Player
var player_class
var current_wave

var exp = 0.0
var level = 0

var money = 0

var projectile_scene:PackedScene

var max_health
var current_weapon:weapon_resource
var direction
var pickup_reach:int
var current_health:int
var damage:int
var pierce:int
var cooldown:float
var _speed:float
var dash_speed:float
var projectile_amount:int
var projectile_spread:float
var projectile_lifetime:float
var weapon_type
var subclass
