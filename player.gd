extends CharacterBody2D

@export var acceleration = 1750.0
@export var max_speed = 20000.0
@export var rotation_speed = 0.08
@export var health = 3.0
@export var iframes = 2.5
@export var reload_speed = 0.5
@export var bullet_speed = 900.0
@export var bullet_range = 1.5
@export var starting_health = 3.0
@export var damage = 1.0
@export var bullet_size = 1.0
@export var friction = 0.96
@export var backwards_multiplier = 0.0
@export var rockets = 0
@export var rocket_reload_speed = 7.5
@export var god_mode = []
@export var lightning = 0
@export var lightning_reload_speed = 5.0
@export var weapon = "Normal"
@export var ramming = 2.0
@export var pierce = 1.0
@export var destruction = false
var reload = 0
var rocket_reload = 0
var lightning_reload = 0
var invincibility = 0
var rot_speed = 0
var screen_size
var bulletpath = preload("res://Bullet.tscn")
var code = []

func dist(p, q):
	return ((p.x - q.x) ** 2 + (p.y - q.y) ** 2) ** 0.5

# Called when the node enters the scene tree for the first time.
func _ready():
	position = Vector2(864, 486)
	screen_size = get_viewport_rect().size
	scale = Vector2(1.5, 1.5)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var main = get_parent()
	if not rockets:
		$Rocket.visible = false
	if not lightning:
		$Lightning.visible = false
	if invincibility > 0 or len(god_mode):
		invincibility -= delta * int(not main.paused)
		$InvincibleShield.visible = true
	else:
		$InvincibleShield.visible = false
	if reload > 0:
		reload -= delta * int(not main.paused)
	if rocket_reload > 0:
		rocket_reload -= delta * int(not main.paused)
		if rocket_reload < 0:
			$Rocket.visible = true
	if lightning_reload > 0:
		lightning_reload -= delta * int(not main.paused)
			
	if not main.paused:
		velocity.x *= (friction ** 60) ** delta
		velocity.y *= (friction ** 60) ** delta
	position += velocity * delta * 1.5 * int(not main.paused)
	if Input.is_action_pressed("move_forward"):
		if velocity.length() <= max_speed * delta:
			velocity.x += sin(rotation) * acceleration * delta * 1.5 * int(not main.paused)
			velocity.y -= cos(rotation) * acceleration * delta * 1.5 * int(not main.paused)
		$EngineAnimation.play("Move")
	if Input.is_action_pressed("move_backward"):
		if velocity.length() <= max_speed * backwards_multiplier * delta:
			velocity.x += sin(rotation) * acceleration * -backwards_multiplier * delta * 1.5 * int(not main.paused)
			velocity.y -= cos(rotation) * acceleration * -backwards_multiplier * delta * 1.5 * int(not main.paused)
		if backwards_multiplier:
			$EngineAnimation.play("Move")
	if Input.is_action_pressed("turn_right"):
		rotation += rotation_speed * int(not main.paused)
		$EngineAnimation.play("Move")
	if Input.is_action_pressed("turn_left"):
		rotation -= rotation_speed * int(not main.paused)
		$EngineAnimation.play("Move")
	if not (Input.is_action_pressed("move_forward") or Input.is_action_pressed("turn_right") or Input.is_action_pressed("turn_left")):
		$EngineAnimation.play("Idle")
	if Input.is_action_pressed("shoot"):
		code = []
		$WeaponAnimation.play(weapon + "Shoot")
		if reload <= 0 and not main.paused:
			var Bullet = bulletpath.instantiate()
			reload = reload_speed
			Bullet.bullet_type = weapon
			Bullet.rotation = global_rotation
			Bullet.position = global_position
			Bullet.speed = bullet_speed
			Bullet.max_age = bullet_range
			Bullet.damage = damage
			Bullet.pierce = pierce
			Bullet.scale = Vector2(bullet_size, bullet_size)
			Bullet.velocity = velocity
			get_parent().add_child(Bullet)
	else:
		$WeaponAnimation.play(weapon + "Idle")
	if Input.is_action_pressed("rocket") and rockets:
		code = []
		if rocket_reload <= 0 and not main.paused:
			$Rocket.visible = false
			for i in range(rockets * 2 + 2):
				var Bullet = bulletpath.instantiate()
				rocket_reload = rocket_reload_speed
				Bullet.bullet_type = "Rocket"
				Bullet.position = $Positions.get_node("Position" + str(i + 1)).global_position
				Bullet.rotation = atan2(Bullet.global_position.y - global_position.y, Bullet.global_position.x - global_position.x) + PI / 2
				Bullet.speed = bullet_speed / 2
				Bullet.max_age = bullet_range
				Bullet.damage = damage * rockets * 2
				Bullet.pierce = 1
				Bullet.scale = Vector2(1, 1)
				Bullet.explosion_size = rockets * 2
				Bullet.velocity = velocity
				get_parent().add_child(Bullet)
	if Input.is_action_pressed("zap") and lightning:
		code = []
		if lightning_reload <= 0 and not main.paused:
			$Lightning.play("Fire")
			var Bullet = bulletpath.instantiate()
			lightning_reload = lightning_reload_speed
			Bullet.bullet_type = "Blast"
			Bullet.position = global_position
			Bullet.rotation = 0
			Bullet.speed = lightning * 0.2
			Bullet.max_age = 2 * lightning - 1
			Bullet.age = -0.2 + (lightning - 1) * 0.066666666666666666666666666666666666666666666666666666
			Bullet.visible = false
			Bullet.damage = (lightning * 8) + damage - 2
			Bullet.pierce = 999
			Bullet.scale = Vector2(lightning * 2 + 3, lightning * 2 + 3)
			get_parent().add_child(Bullet)
			

	if Input.is_action_just_pressed("b") and len(god_mode) == 0:
		code = ["b"]
	elif Input.is_action_just_pressed("e") and len(god_mode) == 0:
		if code == ["b"] or code == ["b", "e"]:
			code.append("e")
		else:
			code = []
	elif Input.is_action_just_pressed("p") and len(god_mode) == 0:
		if code == ["b", "e", "e"]:
			$Rocket.visible = true
			god_mode = [rockets, lightning, reload_speed, rocket_reload_speed, lightning_reload_speed, damage, starting_health, bullet_speed, bullet_range, weapon, ramming, pierce, bullet_size, backwards_multiplier]
			rockets = 2
			lightning = 2
			reload_speed = 0.1
			rocket_reload_speed = 0
			lightning_reload_speed = 0
			damage = 1000
			health = 10000
			starting_health = 10000
			invincibility = 10000000
			bullet_speed = 1500
			bullet_range = 5
			weapon = "Big"
			ramming = 1000
			pierce = 1000
			bullet_size = 5
			rocket_reload = 0
			lightning_reload = 0
			backwards_multiplier = 1.0
#			if main.paused:
#				$"../Pause/GamePaused".visible = false
#				$"../Pause/DevConsole".visible = true
		code = []
	elif Input.is_action_just_pressed("g") and len(god_mode) != 0:
		code = []
		rockets = god_mode[0]
		lightning = god_mode[1]
		reload_speed = god_mode[2]
		rocket_reload_speed = god_mode[3]
		lightning_reload_speed = god_mode[4]
		damage = god_mode[5]
		starting_health = god_mode[6]
		bullet_speed = god_mode[7]
		bullet_range = god_mode[8]
		weapon = god_mode[9]
		ramming = god_mode[10]
		pierce = god_mode[11]
		bullet_size = god_mode[12]
		backwards_multiplier = god_mode[13]
		health = starting_health
		invincibility = 0
		god_mode = []
		if rockets:
			$Rocket.visible = true
		if lightning:
			$Lightning.visible = true
		rocket_reload = 0
		lightning_reload = 0
#		if main.paused:
#			$"../Pause/GamePaused".visible = true
#			$"../Pause/DevConsole".visible = false
	if Input.is_action_just_pressed("h"):
		if (not "b" in code) and (not "e" in code) and (not "p" in code):
			code.append("h")
		else:
			code = ["h"]
		if code == ["h", "h", "h"]:
			health = starting_health
			code = []
	if len(god_mode):
		health = 10000
		
	if position.x > screen_size.x:
		position.x = 0
	if position.x < 0:
		position.x = screen_size.x
	if position.y > screen_size.y:
		position.y = 0
	if position.y < 0:
		position.y = screen_size.y
	
	if health <= 0:
		var savedStats = get_parent().savedStats
		position = Vector2(852, 516)
		for child in $"../Asteroids".get_children():
			child.queue_free()
		visible = true
		get_parent().level = savedStats[0]
		get_parent().time = 0
		get_parent().fighting = false
		get_parent().get_node("Sign").visible = true
		get_parent().get_node("Sign").get_node("Choose").visible = false
		get_parent().get_node("Sign").get_node("Upg1").visible = false
		get_parent().get_node("Sign").get_node("Upg2").visible = false
		get_parent().get_node("Sign").get_node("Progress").visible = false
		get_parent().get_node("Sign").get_node("You Died").visible = true
		get_parent().get_node("Sign").get_node("Press Space").visible = true
		get_parent().get_node("Sign").get_node("Checkpoint").visible = false
		get_parent().asteroidsDestroyed = 0
		#[lvl, accel, max_spd, rot_speed, hp, iframes, rld_spd, bul_spd, bul_range, start_hp, dmg, bul_size, fric, back, rock, rock_rld_spd, zap, zap_rld_spd, weapon, ram, pierce, destruction]
		acceleration = savedStats[1]
		max_speed = savedStats[2]
		rotation_speed = savedStats[3]
		health = savedStats[4]
		iframes = savedStats[5]
		reload_speed = savedStats[6]
		bullet_speed = savedStats[7]
		bullet_range = savedStats[8]
		starting_health = savedStats[9]
		damage = savedStats[10]
		bullet_size = savedStats[11]
		friction = savedStats[12]
		backwards_multiplier = savedStats[13]
		rockets = savedStats[14]
		rocket_reload_speed = savedStats[15]
		god_mode = []
		lightning = savedStats[16]
		lightning_reload_speed = savedStats[17]
		weapon = savedStats[18]
		ramming = savedStats[19]
		pierce = savedStats[20]
		destruction = savedStats[21]
		get_parent().asteroidsDestroyed = 0
		get_parent().asteroidsSpawned = 0
		get_parent().timeElapsed = 0
		get_parent().bossAsteroidsDestroyed = 0
		get_parent().minibossAsteroidsDestroyed = 0
		get_parent().bossDamageDealt = 0
		$"../Sign".possible_upgrades["Health"][0] = savedStats[22][0]
		$"../Sign".possible_upgrades["Reload"][0] = savedStats[22][1]
		$"../Sign".possible_upgrades["Damage"][0] = savedStats[22][2]
		$"../Sign".possible_upgrades["Range"][0] = savedStats[22][3]
		$"../Sign".possible_upgrades["Movement"][0] = savedStats[22][4]
		$"../Sign".possible_upgrades["Rockets"][0] = savedStats[22][5]
		$"../Sign".possible_upgrades["Bomb"][0] = savedStats[22][6]
