extends Node2D

var dani_class = preload("res://resources/classes/dani.tres")
var eddy_class = preload("res://resources/classes/eddy.tres")
var henry_class = preload("res://resources/classes/henry.tres")
var michael_class = preload("res://resources/classes/michael.tres")

var easy_difficulty = preload("res://resources/easy_difficulty_scaling.tres")
var medium_difficulty = preload("res://resources/difficulty_scaling.tres")
var hard_difficulty = preload("res://resources/hard_difficulty_scaling.tres")

var class_chosen = false
var difficulty_chosen = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Global.exp = 0.0
	Global.level = 0

	Global.money = 0

	Global.starting_weapon = null
	Global.projectile_bounce = false
	Global.projectile_home = false
	Global.projectile_split = false
	Global.projectile_split_amount = 0
	Global.projectile_grow = false
	Global.projectile_grow_speed = 0
	Global.can_attack = true
	Global.is_attacking = false
	Global.weapon_name
	Global.damage = 0
	Global.pierce = 0
	Global.cooldown = 1
	Global.speed = 0
	Global.bullet_speed = 0
	Global.projectile_amount = 0
	Global.projectile_spread = 0
	Global.projectile_lifetime = 0
	Global.max_health = 0
	Global.dash_speed = 0


func _on_texture_button_button_up() -> void:
	Global.player_class = dani_class
	class_chosen = true
	#get_tree().change_scene_to_file("res://scenes/yellow.tscn")

func _on_texture_button_2_button_up() -> void:
	Global.player_class = eddy_class
	class_chosen = true
	#get_tree().change_scene_to_file("res://scenes/yellow.tscn")

func _on_texture_button_3_button_up() -> void:
	Global.player_class = henry_class
	class_chosen = true
	#get_tree().change_scene_to_file("res://scenes/yellow.tscn")

func _on_texture_button_4_button_up() -> void:
	Global.player_class = michael_class
	class_chosen = true
	#get_tree().change_scene_to_file("res://scenes/yellow.tscn")


func _on_difficulty_button_button_up() -> void:
	Global.difficulty = easy_difficulty
	difficulty_chosen = true

func _on_difficulty_button_2_button_up() -> void:
	Global.difficulty = medium_difficulty
	difficulty_chosen = true


func _on_difficulty_button_3_button_up() -> void:
	Global.difficulty = hard_difficulty
	difficulty_chosen = true

func _on_begin_button_button_up() -> void:
	if class_chosen == true and difficulty_chosen == true:
		get_tree().change_scene_to_file("res://scenes/red.tscn")
