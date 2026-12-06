extends Node2D
var time = 0
var level = 0
var fighting = false
var asteroidPath = preload("res://Asteroid.tscn")
var rng = RandomNumberGenerator.new()
var asteroidsDestroyed = 0
var asteroidsSpawned = 0
var timeElapsed = 0
var bossAsteroidsDestroyed = 0
var minibossAsteroidsDestroyed = 0
var bossDamageDealt = 0
var savedStats = [0, 1750.0, 20000.0, 0.08, 3.0, 2.5, 0.5, 1200.0, 1.5, 3.0, 1.0, 1.0, 0.96, 0.0, 0, 7.5, 0, 5.0, "Normal", 2.0, 1.0, false, [0, 0, 0, 0, 0, 0, 0]]
var section = 0
var stupidTime = 0
var irreleavent = false
var paused = false
var before_fighting = false
#[lvl, accel, max_spd, rot_speed, hp, iframes, rld_spd, bul_spd, bul_range, start_hp, dmg, bul_size, fric, back, rock, rock_rld_spd, zap, zap_rld_spd, weapon, ram, pierce, destruction]

# Called when the node enters the scene tree for the first time.
func _ready():
	$Black.modulate.a = 0
	$Earth.visible = false
	$Pause.visible = false
	$Earth/EarthSprite.play("SPIN")
	irreleavent = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if time > 0:
		time -= delta
	if stupidTime > 0:
		stupidTime -= delta
	if fighting:
		timeElapsed += delta * 100
	if time <= 0 and fighting:
		var Asteroid = asteroidPath.instantiate()
		#time = rng.randi_range(100, 500)
		if level == 1:
			Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * rng.randf_range(180, 240), cos(rng.randf_range(-PI,PI)) * rng.randf_range(180, 240))
			var size = rng.randf_range(3, 1.2)
			Asteroid.scale = Vector2(size, size)
			Asteroid.health = 1
			Asteroid.splitting = 0
			Asteroid.asteroid_sprite = 1
			asteroidsSpawned += 1
			Asteroid.size_list = [2, 1.5, 1]
			time = 2.5 #2.5
			
		elif level == 2:
			Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * rng.randf_range(150, 300), cos(rng.randf_range(-PI,PI)) * rng.randf_range(150, 300))
			var size = rng.randf_range(3, 1.2)
			Asteroid.scale = Vector2(size, size)
			Asteroid.health = 2
			Asteroid.splitting = 0
			Asteroid.asteroid_sprite = 7
			asteroidsSpawned += 1
			time = 3.5 #3.5
		
		elif level == 3:
			Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * rng.randf_range(180, 240), cos(rng.randf_range(-PI,PI)) * rng.randf_range(180, 240))
			var size = rng.randf_range(3.75, 1.5)
			Asteroid.scale = Vector2(size, size)
			Asteroid.health = rng.randi_range(3, 5)
			Asteroid.splitting = 0
			Asteroid.asteroid_sprite = 7
			asteroidsSpawned += 1
			time = 1.5
			
		elif level == 4:
			if asteroidsSpawned == 0:
				Asteroid.velocity = Vector2(sin(0.75 * PI) * 150, sin(0.75 * PI) * 150)
				Asteroid.scale = Vector2(4.5, 4.5)
				Asteroid.health = 25
				Asteroid.splitting = 0
				Asteroid.asteroid_sprite = 8
				Asteroid.boss = 2
			else:
				Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * rng.randf_range(200, 300), cos(rng.randf_range(-PI,PI)) * rng.randf_range(200, 300))
				var size = rng.randf_range(2.7, 1.5)
				Asteroid.scale = Vector2(size, size)
				Asteroid.health = 1.5
				Asteroid.splitting = 0
				Asteroid.asteroid_sprite = 7
			asteroidsSpawned += 1
			time = 2.5
			
		elif level == 5:
			Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * rng.randf_range(200, 300), cos(rng.randf_range(-PI,PI)) * rng.randf_range(200, 300))
			var generation = rng.randi_range(0, 2)
			Asteroid.splitting = 2
			Asteroid.generation = generation
			Asteroid.max_generation = 2
			Asteroid.health = 1
			Asteroid.size_list = [3, 2.25, 1.5]
			Asteroid.asteroid_sprite = 6
			
			asteroidsSpawned += 1
			time = 4
			
		elif level == 6:
			Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * rng.randf_range(180, 240), cos(rng.randf_range(-PI,PI)) * rng.randf_range(180, 240))
			Asteroid.splitting = 8
			Asteroid.generation = 0
			Asteroid.max_generation = 1
			Asteroid.health = 1
			Asteroid.size_list = [3.375, 1.875]
			Asteroid.asteroid_sprite = 6
			asteroidsSpawned += 1
			time = 3.25
		
		elif level == 7:
			if asteroidsSpawned <= 3:
				Asteroid.velocity = Vector2(sin((0.25 + asteroidsSpawned * 0.5) * PI) * 120, cos((0.25 + asteroidsSpawned * 0.5) * PI) * 120)
				Asteroid.scale = Vector2(3.75, 3.75)
				Asteroid.health = 40
				Asteroid.splitting = 0
				Asteroid.asteroid_sprite = 8
				Asteroid.boss = 1
				asteroidsSpawned += 1
				if asteroidsSpawned <= 3:
					time = 0.01
				else:
					time = 3
			else:
				Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * rng.randf_range(100, 300), cos(rng.randf_range(-PI,PI)) * rng.randf_range(100, 300))
				Asteroid.splitting = 3
				Asteroid.generation = 0
				Asteroid.max_generation = 1
				Asteroid.health = 1
				Asteroid.size_list = [2.25, 1.5]
				Asteroid.asteroid_sprite = 6
				
				asteroidsSpawned += 1
				time = 5
		
		elif level == 8:
			if asteroidsSpawned == 0:
				Asteroid.velocity = Vector2(sin((0.25 + asteroidsSpawned * 0.5) * PI) * 120, cos((0.25 + asteroidsSpawned * 0.5) * PI) * 120)
				Asteroid.splitting = 4 #40 total
				Asteroid.splitting_list = [3, 3, 3, 3]
				Asteroid.generation = 0
				Asteroid.max_generation = 3
				Asteroid.health_list = [20, 17, 4, 1]
				Asteroid.asteroid_sprite = 6
				Asteroid.size_list = [4.5, 3.75, 3, 2.25]
				Asteroid.boss = 0
				asteroidsSpawned += 1
				time = 999999999999999999
		
		elif level == 9:
			var angle = rng.randf_range(-PI,PI)
			Asteroid.velocity = Vector2(sin(angle) * rng.randf_range(200, 360) * range(-1, 3, 2)[rng.randi_range(0, 1)], cos(angle) * rng.randf_range(200, 360) * range(-1, 3, 2)[rng.randi_range(0, 1)])
			var size = rng.randf_range(3, 1.5)
			Asteroid.scale = Vector2(size, size)
			Asteroid.health = 1
			Asteroid.splitting = 0
			Asteroid.explosive = 3
			Asteroid.asteroid_sprite = 2
			asteroidsSpawned += 1
			time = 3
		
		elif level == 10:
			var angle = rng.randf_range(-PI,PI)
			Asteroid.velocity = Vector2(sin(angle) * rng.randf_range(240, 420) * range(-1, 3, 2)[rng.randi_range(0, 1)], cos(angle) * rng.randf_range(240, 420) * range(-1, 3, 2)[rng.randi_range(0, 1)])
			var size = rng.randf_range(3.75, 2.25)
			Asteroid.scale = Vector2(size, size)
			Asteroid.health = 6
			Asteroid.splitting = 0
			Asteroid.explosive = 3.75
			Asteroid.asteroid_sprite = 2
			asteroidsSpawned += 1
			time = 2.5
		
		elif level == 11:
			var angle = rng.randf_range(-PI,PI)
			Asteroid.velocity = Vector2(sin(angle) * rng.randf_range(240, 420) * range(-1, 3, 2)[rng.randi_range(0, 1)], cos(angle) * rng.randf_range(240, 420) * range(-1, 3, 2)[rng.randi_range(0, 1)])
			Asteroid.size_list = [3.75, 3, 2.25]
			Asteroid.health_list = [9, 4, 1]
			Asteroid.splitting = 2
			Asteroid.generation = 0
			Asteroid.max_generation = 2
			Asteroid.explosive = 3.75
			Asteroid.asteroid_sprite = 2
			asteroidsSpawned += 1
			time = 5
		
		elif level == 12:
			if asteroidsSpawned <= 3:
				var angle = 0
				if asteroidsSpawned == 0:
					angle = atan2(get_viewport_rect().size.y, get_viewport_rect().size.x)
				elif asteroidsSpawned == 1:
					angle = atan2(-get_viewport_rect().size.y, get_viewport_rect().size.x)
				elif asteroidsSpawned == 2:
					angle = atan2(-get_viewport_rect().size.y, -get_viewport_rect().size.x)
				elif asteroidsSpawned == 3:
					angle = atan2(get_viewport_rect().size.y, -get_viewport_rect().size.x)
				Asteroid.velocity = Vector2(sin(angle) * 120, cos(angle) * 120)
				Asteroid.scale = Vector2(3.75, 3.75)
				Asteroid.health = 30
				Asteroid.splitting = 0
				Asteroid.asteroid_sprite = 2
				Asteroid.boss = 1
				Asteroid.explosive = 6
				asteroidsSpawned += 1
				if asteroidsSpawned <= 3:
					time = 0.01
			elif asteroidsSpawned == 4:
				Asteroid.velocity = Vector2(sin(PI * 0.4) * 150, cos(PI * 0.4) * 150)
				Asteroid.scale = Vector2(4.5, 4.5)
				Asteroid.health = $Player.damage * (1 / $Player.reload_speed) * 15 + 50
				Asteroid.splitting = 0
				Asteroid.asteroid_sprite = 7
				Asteroid.boss = 1
				asteroidsSpawned += 1
				time = 5
			else:
				var angle = rng.randf_range(-PI,PI)
				Asteroid.velocity = Vector2(sin(angle) * rng.randf_range(-120, 120), cos(angle) * rng.randf_range(-120, 120))
				Asteroid.scale = Vector2(2.625, 2.625)
				Asteroid.health_list = [5, 0.1]
				Asteroid.size_list = [2.625, 1.875]
				Asteroid.generation = 0
				Asteroid.max_generation = 1
				Asteroid.splitting = 0
				Asteroid.special = true
				Asteroid.asteroid_sprite = 5
				Asteroid.boss = 0
				asteroidsSpawned += 1
				time = 4
		else:
			time = 9223372036854775807
		
		$Asteroids.add_child(Asteroid)
	if $Player.health > 0:
		if asteroidsDestroyed >= 15 and level == 1: #15
			end("Upgrade")
		if asteroidsDestroyed >= 10 and level == 2: #10
			end("Upgrade")
		if timeElapsed >= 3000 and level == 3: #3000
			end("Upgrade")
		if bossAsteroidsDestroyed >= 1 and level == 4: #1
			end("UpgradeCheckpoint")

		if asteroidsDestroyed >= 40 and level == 5: #40
			end("Upgrade")
		if timeElapsed >= 4500 and level == 6: #4500
			end("Upgrade")
		if minibossAsteroidsDestroyed >= 4 and level == 7: #4
			end("Upgrade")
		if asteroidsDestroyed >= 40 and level == 8: #40
			end("UpgradeCheckpoint")
		
		if asteroidsDestroyed >= 10 and level == 9: #10
			end("Upgrade")
		if timeElapsed >= 3000 and level == 10: #3000
			end("Upgrade")
		if asteroidsDestroyed >= 20 and level == 11: #20
			end("Upgrade")
		if minibossAsteroidsDestroyed >= 5 and level == 12: #5
			fighting = false
			for asteroid in $Asteroids.get_children():
				asteroid.splitting = 0
				asteroid.splitting_list = 0
				asteroid.special = false
				asteroid.health = 0
			$Black.modulate.a = 0
			level = 100
			time = 999
			
		if section == 1 and stupidTime <= 0 and not $Earth.credits:
			$Black.modulate.a -= delta * 0.5
			if $Black.modulate.a >= 1:
				section = 2
		if irreleavent:
			$Earth.visible = true
		if len($Asteroids.get_children()) == 0 and level == 100 and time <= 0 and section == 0 and not $Earth.credits and not irreleavent:
			$Black.modulate.a += delta * 0.5
			if $Black.modulate.a >= 1:
				section = 1
				stupidTime = 0.5
				$UI.visible = false
				$Asteroids.visible = false
				$Player.global_position = Vector2(1704, 486)
				$Player.rotation = 270
				irreleavent = true
		if len($Asteroids.get_children()) == 0 and level == 100 and time > 2 and not $Earth.credits:
			time = 2
			$Black.modulate.a = 0
	if Input.is_action_just_pressed("pause") and not Input.is_action_just_pressed("p") and not level == 100:
		paused = not paused
		if paused:
			before_fighting = fighting
			$Pause.visible = true
			$UI.visible = false
			$Black.modulate.a = 0.588
			fighting = false
		else:
			$Pause.visible = false
			$Black.modulate.a = 0
			$UI.visible = true
			fighting = before_fighting
			before_fighting = fighting

func choose_upgrades():
	var truly_possible_upgrades = []
	for possible_upgrade in $Sign.possible_upgrades.keys():
		if $Sign.possible_upgrades[possible_upgrade][0] != 2:
			truly_possible_upgrades.append(possible_upgrade)
	var first_upgrade_num
	var first_upgrade
	if len(truly_possible_upgrades) == 0:
		first_upgrade_num = 0
		first_upgrade = null
	else: 
		first_upgrade_num = rng.randi_range(0, len(truly_possible_upgrades) - 1)
		first_upgrade = truly_possible_upgrades[first_upgrade_num]
		truly_possible_upgrades.remove_at(first_upgrade_num)
	
	var second_upgrade_num
	var second_upgrade
	if len(truly_possible_upgrades) == 0:
		second_upgrade_num = 0
		second_upgrade = null
	else:
		second_upgrade_num = rng.randi_range(0, len(truly_possible_upgrades) - 1)
		second_upgrade = truly_possible_upgrades[second_upgrade_num]
	$Sign.upgrades = [first_upgrade, second_upgrade]
	if first_upgrade:
		$Sign.get_node("Upg1/UpgIcon1").play($Sign.possible_upgrades[$Sign.upgrades[0]][$Sign.possible_upgrades[$Sign.upgrades[0]][0] + 1])
		$"Sign/Upg1".tooltip_text = $Sign.possible_upgrades[$Sign.upgrades[0]][$Sign.possible_upgrades[$Sign.upgrades[0]][0] + 3]
	else:
		$Sign.get_node("Upg1/UpgIcon1").play("O")
		$"Sign/Upg1".tooltip_text = ""
	if second_upgrade:
		$Sign.get_node("Upg2/UpgIcon2").play($Sign.possible_upgrades[$Sign.upgrades[1]][$Sign.possible_upgrades[$Sign.upgrades[1]][0] + 1])
		$"Sign/Upg2".tooltip_text = $Sign.possible_upgrades[$Sign.upgrades[1]][$Sign.possible_upgrades[$Sign.upgrades[1]][0] + 3]
	else:
		$Sign.get_node("Upg2/UpgIcon2").play("O")
		$"Sign/Upg2".tooltip_text = ""
	$Sign.delay = 2

func end(type):
	fighting = false
	$Sign.visible = true
	$Sign.get_node("Press Space").visible = false
	$Sign.get_node("You Died").visible = false
	$Sign.get_node("Progress").visible = type == "Progress" or type == "Checkpoint"
	$Sign.get_node("Choose").visible = type == "Upgrade"
	$Sign.get_node("Upg1").visible = type == "Upgrade"
	$Sign.get_node("Upg2").visible = type == "Upgrade"
	$Sign.get_node("Checkpoint").visible = type == "UpgradeCheckpoint"
	asteroidsDestroyed = 0
	asteroidsSpawned = 0
	timeElapsed = 0
	bossAsteroidsDestroyed = 0
	minibossAsteroidsDestroyed = 0
	bossDamageDealt = 0
	$Player.health = $Player.starting_health
	if type == "Upgrade":
		choose_upgrades()
	for child in $Asteroids.get_children():
		child.queue_free()

	if type == "UpgradeCheckpoint":
		choose_upgrades()
		savedStats = [level, $Player.acceleration, $Player.max_speed, $Player.rotation_speed, $Player.health, $Player.iframes, $Player.reload_speed, $Player.bullet_speed, $Player.bullet_range, $Player.starting_health, $Player.damage, $Player.bullet_size, $Player.friction, $Player.backwards_multiplier, $Player.rockets, $Player.rocket_reload_speed, $Player.lightning, $Player.lightning_reload_speed, $Player.weapon, $Player.ramming, $Player.pierce, $Player.destruction, [$Sign.possible_upgrades["Health"][0], $Sign.possible_upgrades["Reload"][0], $Sign.possible_upgrades["Damage"][0], $Sign.possible_upgrades["Range"][0], $Sign.possible_upgrades["Movement"][0], $Sign.possible_upgrades["Rockets"][0], $Sign.possible_upgrades["Bomb"][0]]]

