extends Node2D

@onready var _spawn_timer = $Timer
@onready var _wave_timer = $wave_timer
@onready var upgrade_menu = $Node2D
@onready var enemies = $enemies
@onready var wave_display =$"../CharacterBody2D/Label2"
@onready var wave_time_left_label = $"../CharacterBody2D/Label4"

@onready var red_basic_timer =$RedBasicTimer
@onready var red_projectile_timer =$RedprojectileTimer
@onready var red_charger_timer =$RedchargerTimer
@onready var red_basic_elite_timer =$RedBasicEliteTimer
@onready var red_projectile_elite_timer =$RedprojectileEliteTimer
@onready var red_hybrid_grunt_timer =$RedhybridgruntTimer
@onready var red_projectile_grunt_timer =$RedprojectilegruntTimer

@onready var yellow_basic_timer = $YellowBasicTimer
@onready var yellow_projectile_timer = $YellowProjectileTimer
@onready var yellow_basic_grunt_timer = $YellowBasicGruntTimer
@onready var yellow_basic_spawner_timer = $YellowBasicSpawnerTimer
@onready var yellow_basic_charger_timer =$YellowChargerTimer
@onready var yellow_elite_charger_timer = $YellowEliteChargerTimer

@onready var shop_window1 = $Node2D/shop_window/TextureButton
@onready var shop_window2 = $Node2D/shop_window2/TextureButton2
@onready var shop_window3 = $Node2D/shop_window3/TextureButton3

@onready var shop_icon1 =$Node2D/shop_window/Sprite2D
@onready var shop_icon2 =$Node2D/shop_window2/Sprite2D
@onready var shop_icon3 =$Node2D/shop_window3/Sprite2D

@onready var shop_description1 = $Node2D/shop_window/Label2
@onready var shop_description2 = $Node2D/shop_window2/Label3
@onready var shop_description3 = $Node2D/shop_window3/Label4

@onready var shop_label1 = $Node2D/shop_window/Label
@onready var shop_label2 = $Node2D/shop_window2/Label2
@onready var shop_label3 = $Node2D/shop_window3/Label3
@onready var reroll_label = $Node2D/TextureButton4/Label
var reusable_enemies_scene = preload("res://scenes/enemies.tscn")

var wave_length = 5
var has_finished_wave = false
var can_continue = false
#10

var has_spawned_boss = false

var red_basic_spawn_cooldown = 1.0
var red_basic_projectile_spawn_cooldown = 2.0
var red_basic_charger_spawn_cooldown = 3.0
var red_elite_basic_spawn_cooldown = 4.0
var red_elite_projectile_spawn_cooldown = 5.0
var red_hybrid_grunt_spawn_cooldown = 5.0
var red_projectile_grunt_spawn_cooldown = 4

var yellow_basic_spawn_cooldown = 1.0
var yellow_projectile_spawn_cooldown = 2
var yellow_basic_grunt_spawn_cooldown = 1.4
var yellow_basic_spawner_spawn_cooldown = 4
var yellow_basic_charger_spawn_cooldown = 3.5
var yellow_elite_charger_spawn_cooldown = 5

var enemy_spawn_marker = preload("res://assets/enemy_spawn_marker.tscn")

var current_wave = 1
var rand_enemy

var dumbell_times_bought = 1
var sharpshooter_times_bought = 1
var danis_milk_times_bought = 1
var extendo_grabber_times_bought = 1
var boots_times_bought = 1
var efficiency_times_bought = 1
var jelly_times_bought = 1
var heat_seeker_times_bought = 1
var duplicator_times_bought = 1
var seed_times_bought = 1
var explosives_times_bought = 1

var red_basic = preload("res://scenes/enemies/red/red_basic_enemy.tscn")
var red_basic_projectile = preload("res://scenes/enemies/red/red_projectile_enemy.tscn")
var red_basic_charger = preload("res://scenes/enemies/red/red_charger.tscn")
var red_elite_basic = preload("res://scenes/enemies/red/red_basic_elite.tscn")
var red_elite_projectile = preload("res://scenes/enemies/red/red_elite_projectile.tscn")
var red_hybrid_grunt = preload("res://scenes/enemies/red/red_hybrid.tscn")
var red_projectile_grunt = preload("res://scenes/enemies/red/red_projectile_grunt.tscn")

var yellow_basic = preload("res://resources/yellow_basic.tscn")
var yellow_projectile = preload("res://resources/yellow_projectile.tscn")
var yellow_basic_grunt = preload("res://resources/yellow_basic_grunt.tscn")
var yellow_basic_spawner = preload("res://resources/yellow_spawner.tscn")
var yellow_basic_charger = preload("res://resources/Yellow_basic_charger.tscn")
var yellow_elite_charger = preload("res://resources/Yellow_elite_charger.tscn")
var yellow_boss = preload("res://resources/Yellow_BOSS.tscn")

var dumbell = preload("res://resources/Dumbell.tscn")
var sharp_shooter = preload("res://resources/sharp_shooter.tscn")
var danis_milk = preload("res://resources/dani's_milk.tscn")
var extendo_grabber = preload("res://resources/extendo-grabber.tscn")
var boots = preload("res://resources/boots.tscn")
var efficiency = preload("res://resources/efficiency.tscn")
var jelly = preload("res://resources/jelly.tscn")
var heat_seeker = preload("res://scenes/Heat_seeker.tscn")
var duplicator = preload("res://resources/duplicator.tscn")
var seed = preload("res://resources/upgrades/Seed.tscn")
var explosives = preload("res://resources/upgrades/Explosives.tscn")

var soldout = preload("res://resources/soldout.tscn")

var shop1_item
var shop2_item
var shop3_item

var shop1_cost
var shop2_cost
var shop3_cost
var reroll_cost = 1



var can_spawn_boss = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_wave = 1
	_start_wave(current_wave)
	Global.can_finish_wave = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wave_time_left_label.text = "Time Left:" + str(ceili(_wave_timer.time_left))
	wave_display.text = str(current_wave)
	$Node2D.global_position = Global.Player.global_position
	reroll_label.text = "Reroll: " + str(reroll_cost)
	if Global.can_finish_wave == true and has_finished_wave == true:
		_stop_wave()
	Global.enemy_scene = enemies
func _on_timer_timeout() -> void:
	_spawn_timer.start(0.1)


func _on_wave_timer_timeout() -> void:
	_stop_wave()


func _start_wave(wave: int):
	has_finished_wave = false
	Global.can_finish_wave = true
	if current_wave != 0 and current_wave != 1:
		Global.Player.current_health = Global.Player.max_health
		Global.current_wave += 1
	else:
		Global.current_wave = 1
	if get_parent().colour == "red":

		red_basic_timer.start(red_basic_spawn_cooldown)
		red_projectile_timer.start(red_basic_projectile_spawn_cooldown)
		red_charger_timer.start(red_basic_charger_spawn_cooldown)
		if current_wave < 3:
			red_charger_timer.stop()
		red_basic_elite_timer.start(red_elite_basic_spawn_cooldown)
		if current_wave < 4:
			red_basic_elite_timer.stop()
		red_projectile_elite_timer.start(red_elite_projectile_spawn_cooldown)
		if current_wave < 3:
			red_projectile_elite_timer.stop()
		red_hybrid_grunt_timer.start(red_hybrid_grunt_spawn_cooldown)
		if current_wave < 5:
			red_hybrid_grunt_timer.stop()
		red_projectile_grunt_timer.start(red_projectile_grunt_spawn_cooldown)
		if current_wave < 4:
			red_projectile_grunt_timer.stop()
		if current_wave > 10:
			get_tree().change_scene_to_file("res://scenes/yellow.tscn")



	elif get_parent().colour == "yellow":
		yellow_basic_timer.start(yellow_basic_spawn_cooldown)
		yellow_projectile_timer.start(yellow_projectile_spawn_cooldown)
		yellow_basic_grunt_timer.start(yellow_basic_grunt_spawn_cooldown)
		yellow_basic_spawner_timer.start(yellow_basic_spawner_spawn_cooldown)
		yellow_basic_charger_timer.start(yellow_basic_charger_spawn_cooldown)

		if current_wave <3:
			yellow_basic_grunt_timer.stop()
		if current_wave < 4:
			yellow_basic_charger_timer.stop()
		if current_wave < 6:
			yellow_elite_charger_timer.stop()
		if current_wave >10:
			Global.can_finish_wave = false
			_spawn_enemy(yellow_boss)
	_wave_timer.start(wave_length)
	$Node2D.hide()
	if shop_icon1.get_child(0) != null:
		shop_icon1.get_child(0).queue_free()
		shop_icon2.get_child(0).queue_free()
		shop_icon3.get_child(0).queue_free()
func _stop_wave():
	has_finished_wave = true
	if Global.can_finish_wave == true:
		Global.can_finish_wave = false
		_wave_timer.stop()
		
		
		
		red_basic_spawn_cooldown /= 1.5
		red_basic_projectile_spawn_cooldown /= 1.5
		red_basic_charger_spawn_cooldown /= 1.5
		red_elite_basic_spawn_cooldown /= 1.5
		red_elite_projectile_spawn_cooldown /= 1.5
		red_hybrid_grunt_spawn_cooldown /= 1.5
		
		yellow_basic_spawn_cooldown /= 1.7
		yellow_projectile_spawn_cooldown /=1.7
		yellow_basic_grunt_spawn_cooldown /=1.7
		yellow_basic_spawner_spawn_cooldown/=1.7
		yellow_basic_charger_spawn_cooldown/=1.7
		yellow_elite_charger_spawn_cooldown/=1.7

		Global.Player.current_health = Global.Player.max_health
		if get_parent().colour == "red":
			red_basic_timer.stop()
			red_projectile_timer.stop()
			red_charger_timer.stop()
			red_basic_elite_timer.stop()
			red_projectile_elite_timer.stop()
			red_hybrid_grunt_timer.stop()
			red_projectile_grunt_timer.stop()
		elif get_parent().colour == "yellow":
			yellow_basic_timer.stop()
			yellow_projectile_timer.stop()
			yellow_basic_grunt_timer.stop()
			yellow_basic_spawner_timer.stop()
			yellow_basic_charger_timer.stop()
			yellow_elite_charger_timer.stop()
		
		
		current_wave += 1
		upgrade_menu.visible = true
		wave_length *=1.15
		_open_shop()
		enemies.queue_free()
		var new_reusable_enemies = reusable_enemies_scene.instantiate()
		enemies = new_reusable_enemies
		add_child(enemies)

func _spawn_enemy(enemy: PackedScene):
	var new_enemy = enemy.instantiate()
	var new_spawn_marker = enemy_spawn_marker.instantiate()
	var new_global_x = randf_range(-582.819,506.427)
	var new_global_y = randf_range(-407.228,591.198)
	new_enemy.difficulty_scale = Global.difficulty
	new_enemy.global_position.x = new_global_x
	new_enemy.global_position.y = new_global_y

	new_spawn_marker.global_position.x = new_global_x
	new_spawn_marker.global_position.y = new_global_y

	enemies.add_child(new_spawn_marker)
	await get_tree().create_timer(1.5).timeout
	if _wave_timer.is_stopped():
		new_enemy.queue_free()
	enemies.add_child(new_enemy)
	if new_spawn_marker != null:
		new_spawn_marker.queue_free()

#func _choose_enemy():
	#var rand_num
	#if current_wave == 1:
		#rand_num = randi_range(1,2)
	#if current_wave == 2:
		#rand_num = randi_range(1,3)
	#if current_wave == 3:
		#rand_num = randi_range(1,3)
	#if current_wave == 4:
		#rand_num = randi_range(1,4)
	#if current_wave == 5:
		#rand_num = randi_range(1,5)
	#if rand_num == 1:
		#rand_enemy = red_basic
	#if rand_num == 2:
		#rand_enemy = red_basic_projectile
	#if rand_num == 3 and current_wave >= red_basic_charger.instantiate().spawn_wave:
		#rand_enemy = red_basic_charger
	#else:
		#return
	#if rand_num == 4 and current_wave >= red_basic_charger.instantiate().spawn_wave:
		#rand_enemy = red_elite_basic
	#else:
		#return
	#if rand_num == 5 and current_wave >= red_basic_charger.instantiate().spawn_wave:
		#rand_enemy = red_elite_projectile
	#else:
		#return





func _on_texture_button_2_button_up() -> void:
	if Global.Player.money >= shop2_cost:
		Global.Player._upgrades.add_child(shop2_item.instantiate())
		Global.Player.money -= shop2_cost
		if shop2_item == dumbell:
			dumbell_times_bought +=1
		if shop2_item == sharp_shooter:
			sharpshooter_times_bought +=1
		if shop2_item == danis_milk:
			danis_milk_times_bought +=1
		if shop2_item == extendo_grabber:
			extendo_grabber_times_bought +=1
		if shop2_item == boots:
			boots_times_bought +=1
		if shop2_item == efficiency:
			efficiency_times_bought +=1
		shop2_item = soldout.instantiate()
		if shop2_item == jelly:
			jelly_times_bought +=1
		if shop2_item == heat_seeker:
			heat_seeker_times_bought +=1
		if shop2_item == duplicator:
			duplicator_times_bought +=1
		if shop2_item == seed:
			seed_times_bought +=1
		if shop2_item == explosives:
			explosives_times_bought +=1
		shop2_cost = 999999999999.0
		shop_icon2.get_child(0).queue_free()
		shop_icon2.add_child(soldout.instantiate())
func _on_red_basic_timer_timeout() -> void:
	_spawn_enemy(red_basic)
	red_basic_timer.start(1)

func _on_redprojectile_timer_timeout() -> void:
	_spawn_enemy(red_basic_projectile)
	red_projectile_timer.start(1.2)
func _on_redcharger_timer_timeout() -> void:
	_spawn_enemy(red_basic_charger)
	red_charger_timer.start(3)

func _on_red_basic_elite_timer_timeout() -> void:
	_spawn_enemy(red_elite_basic)
	red_basic_elite_timer.start(3.5)

func _on_redprojectile_elite_timer_timeout() -> void:
	_spawn_enemy(red_elite_projectile)
	red_projectile_elite_timer.start(3.2)


func _open_shop():
	ceili(reroll_cost)
	if shop_icon1.get_child(0) != null:
		shop_icon1.get_child(0).queue_free()
		shop_icon2.get_child(0).queue_free()
		shop_icon3.get_child(0).queue_free()
	var rand_upgrade1 = randi_range(1,11)
	if rand_upgrade1 == 1:
		shop_icon1.add_child(dumbell.instantiate())
		shop1_item = dumbell
		shop1_cost = 10
		shop1_cost *= (dumbell_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 2:
		shop_icon1.add_child(sharp_shooter.instantiate())
		shop1_item = sharp_shooter
		shop1_cost = 10
		shop1_cost *= (sharpshooter_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 3:
		shop_icon1.add_child(danis_milk.instantiate())
		shop1_item = danis_milk
		shop1_cost = 10
		shop1_cost *= (danis_milk_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 4:
		shop_icon1.add_child(extendo_grabber.instantiate())
		shop1_item = extendo_grabber
		shop1_cost = 10
		shop1_cost *= (extendo_grabber_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 5:
		shop_icon1.add_child(boots.instantiate())
		shop1_item = boots
		shop1_cost = 10
		shop1_cost *= (boots_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 6:
		shop_icon1.add_child(efficiency.instantiate())
		shop1_item = efficiency
		shop1_cost = 10
		shop1_cost *= (efficiency_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 7:
		shop_icon1.add_child(jelly.instantiate())
		shop1_item = jelly
		shop1_cost = 15
		shop1_cost *= (jelly_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 8:
		shop_icon1.add_child(heat_seeker.instantiate())
		shop1_item = heat_seeker
		shop1_cost = 15
		shop1_cost *= (heat_seeker_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 9:
		shop_icon1.add_child(duplicator.instantiate())
		shop1_item = duplicator
		shop1_cost = 15
		shop1_cost *= (duplicator_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 10:
		shop_icon1.add_child(seed.instantiate())
		shop1_item = seed
		shop1_cost = 15
		shop1_cost *= (seed_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	if rand_upgrade1 == 11:
		shop_icon1.add_child(explosives.instantiate())
		shop1_item = explosives
		shop1_cost = 20
		shop1_cost *= (explosives_times_bought * 0.2)
		roundi(shop1_cost)
		shop_label1.text = "$" + str(shop1_cost)
	var rand_upgrade2 = randi_range(1,11)
	if rand_upgrade2 == 1:
		shop_icon2.add_child(dumbell.instantiate())
		shop2_item = dumbell
		shop2_cost = 10
		shop2_cost *= (dumbell_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 2:
		shop_icon2.add_child(sharp_shooter.instantiate())
		shop2_item = sharp_shooter
		shop2_cost = 10
		shop2_cost *= (sharpshooter_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 3:
		shop_icon2.add_child(danis_milk.instantiate())
		shop2_item = danis_milk
		shop2_cost = 10
		shop2_cost *= (danis_milk_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 4:
		shop_icon2.add_child(extendo_grabber.instantiate())
		shop2_item = extendo_grabber
		shop2_cost = 10
		shop2_cost *= (extendo_grabber_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 5:
		shop_icon2.add_child(boots.instantiate())
		shop2_item = boots
		shop2_cost = 10
		shop2_cost *= (boots_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 6:
		shop_icon2.add_child(efficiency.instantiate())
		shop2_item = efficiency
		shop2_cost = 10
		shop2_cost *= (efficiency_times_bought * 0.2)
		round(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 7:
		shop_icon2.add_child(jelly.instantiate())
		shop2_item = jelly
		shop2_cost = 15
		shop2_cost *= (jelly_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 8:
		shop_icon2.add_child(heat_seeker.instantiate())
		shop2_item = heat_seeker
		shop2_cost = 15
		shop2_cost *= (heat_seeker_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 9:
		shop_icon2.add_child(duplicator.instantiate())
		shop2_item = duplicator
		shop2_cost = 15
		shop2_cost *= (duplicator_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 10:
		shop_icon2.add_child(seed.instantiate())
		shop2_item = seed
		shop2_cost = 15
		shop2_cost *= (seed_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	if rand_upgrade2 == 11:
		shop_icon2.add_child(explosives.instantiate())
		shop2_item = explosives
		shop2_cost = 20
		shop2_cost *= (explosives_times_bought * 0.2)
		roundi(shop2_cost)
		shop_label2.text = "$" + str(shop2_cost)
	var rand_upgrade3 = randi_range(1,11)
	if rand_upgrade3 == 1:
		shop_icon3.add_child(dumbell.instantiate())
		shop3_item = dumbell
		shop3_cost = 10
		shop3_cost *= (dumbell_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 2:
		shop_icon3.add_child(sharp_shooter.instantiate())
		shop3_item = sharp_shooter
		shop3_cost = 10
		shop3_cost *= (sharpshooter_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 3:
		shop_icon3.add_child(danis_milk.instantiate())
		shop3_item = danis_milk
		shop3_cost = 10
		shop3_cost *= (danis_milk_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 4:
		shop_icon3.add_child(extendo_grabber.instantiate())
		shop3_item = extendo_grabber
		shop3_cost = 10
		shop3_cost *= (extendo_grabber_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 5:
		shop_icon3.add_child(boots.instantiate())
		shop3_item = boots
		shop3_cost = 10
		shop3_cost *= (boots_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 6:
		shop_icon3.add_child(efficiency.instantiate())
		shop3_item = efficiency
		shop3_cost = 10
		shop3_cost *= (efficiency_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 7:
		shop_icon3.add_child(jelly.instantiate())
		shop3_item = jelly
		shop3_cost = 15
		shop3_cost *= (jelly_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 8:
		shop_icon3.add_child(heat_seeker.instantiate())
		shop3_item = heat_seeker
		shop3_cost = 15
		shop3_cost *= (heat_seeker_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 9:
		shop_icon3.add_child(duplicator.instantiate())
		shop3_item = duplicator
		shop3_cost = 15
		shop3_cost *= (duplicator_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 10:
		shop_icon3.add_child(seed.instantiate())
		shop3_item = seed
		shop3_cost = 15
		shop3_cost *= (seed_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)
	if rand_upgrade3 == 11:
		shop_icon3.add_child(explosives.instantiate())
		shop3_item = explosives
		shop3_cost = 20
		shop3_cost *= (explosives_times_bought * 0.2)
		roundi(shop3_cost)
		shop_label3.text = "$" + str(shop3_cost)



	shop_description1.text = shop1_item.instantiate().upgrade.description
	shop_description2.text = shop2_item.instantiate().upgrade.description
	shop_description3.text = shop3_item.instantiate().upgrade.description
func _on_texture_button_button_up() -> void:
	if Global.Player.money >= shop1_cost:
		Global.Player._upgrades.add_child(shop1_item.instantiate())
		Global.Player.money -= shop1_cost
		if shop1_item == dumbell:
			dumbell_times_bought +=1
		if shop1_item == sharp_shooter:
			sharpshooter_times_bought +=1
		if shop1_item == danis_milk:
			danis_milk_times_bought +=1
		if shop1_item == boots:
			boots_times_bought +=1
		if shop1_item == efficiency:
			efficiency_times_bought +=1
		if shop1_item == jelly:
			jelly_times_bought +=1
		if shop1_item == heat_seeker:
			heat_seeker_times_bought +=1
		if shop1_item == duplicator:
			duplicator_times_bought +=1
		if shop1_item == seed:
			seed_times_bought +=1
		if shop1_item == explosives:
			explosives_times_bought +=1
		shop1_item = soldout.instantiate()
		shop1_cost = 9999999999999.0
		shop_icon1.get_child(0).queue_free()
		shop_icon1.add_child(soldout.instantiate())

func _on_texture_button_3_button_up() -> void:
	if Global.Player.money >= shop3_cost:
		Global.Player._upgrades.add_child(shop3_item.instantiate())
		Global.Player.money -= shop3_cost
		if shop3_item == dumbell:
			dumbell_times_bought +=1
		if shop3_item == sharp_shooter:
			sharpshooter_times_bought +=1
		if shop3_item == danis_milk:
			danis_milk_times_bought +=1
		if shop3_item == extendo_grabber:
			extendo_grabber_times_bought +=1
		if shop3_item == boots:
			boots_times_bought +=1
		if shop3_item == efficiency:
			efficiency_times_bought +=1
		if shop3_item == jelly:
			jelly_times_bought +=1
		if shop3_item == heat_seeker:
			heat_seeker_times_bought +=1
		if shop3_item == duplicator:
			duplicator_times_bought +=1
		if shop3_item == seed:
			seed_times_bought +=1
		if shop3_item == explosives:
			explosives_times_bought += 1
		shop3_item = soldout.instantiate()
		shop3_cost = 999999999999.0
		shop_icon3.get_child(0).queue_free()
		shop_icon3.add_child(soldout.instantiate())


func _on_texture_button_5_button_up() -> void:
	_start_wave(current_wave + 1)


func _on_texture_button_4_button_up() -> void:
	if Global.Player.money >= reroll_cost:
		ceili(reroll_cost)
		Global.Player.money -= reroll_cost
		reroll_cost = ceil(reroll_cost * 1.3)
		_open_shop()


func _on_redhybridgrunt_timer_timeout() -> void:
	_spawn_enemy(red_hybrid_grunt)
	red_hybrid_grunt_timer.start(3.9)


func _on_redprojectilegrunt_timer_timeout() -> void:
	_spawn_enemy(red_projectile_grunt)
	red_projectile_grunt_timer.start(4.1)


func _on_yellow_basic_timer_timeout() -> void:
	_spawn_enemy(yellow_basic)
	yellow_basic_timer.start(1)


func _on_yellow_projectile_timer_timeout() -> void:
	_spawn_enemy(yellow_projectile)
	yellow_projectile_timer.start(3.1)


func _on_yellow_basic_grunt_timer_timeout() -> void:
	_spawn_enemy(yellow_basic_grunt)
	yellow_basic_grunt_timer.start(1.4)


func _on_yellow_basic_spawner_timer_timeout() -> void:
	_spawn_enemy(yellow_basic_spawner)
	yellow_basic_grunt_timer.start(3)




func _on_yellow_elite_charger_timer_timeout() -> void:
	_spawn_enemy(yellow_basic_charger)
	yellow_basic_charger_timer.start(3)


func _on_yellow_charger_timer_timeout() -> void:
	_spawn_enemy(yellow_basic_charger)
	yellow_basic_charger_timer.start(3)
