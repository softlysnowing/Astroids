extends Node2D
var credits = false
var bulletpath = preload("res://Bullet.tscn")
var exploding = false
var rng = RandomNumberGenerator.new()
var explosion_interval = 0
var explosion_time = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	get_node("../Black").modulate.a = 0
	credits = false
	get_node("../Credits").visible = 0
	$Shield.visible = true
	$Shield.modulate.a = 0.0
	modulate.r = 1.0
	modulate.g = 1.0
	modulate.b = 1.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if explosion_time > 0:
		modulate.r = min(explosion_time, 1.0)
		modulate.g = max(explosion_time - 1, 0.0)
		modulate.b = max(explosion_time - 1, 0.0)
		explosion_time -= delta
		position = Vector2(864, 486) + Vector2(rng.randf_range(-10.0, 10.0), rng.randf_range(-10.0, 10.0))
		if explosion_interval <= 0:
			var Bullet = bulletpath.instantiate()
			Bullet.bullet_type = "Rocket"
			Bullet.global_position = global_position + Vector2(rng.randf_range(-250.0, 250.0), rng.randf_range(-250.0, 250.0))
			Bullet.rotation = 0
			Bullet.speed = 0
			Bullet.max_age = -1
			Bullet.damage = 0
			Bullet.pierce = 1
			Bullet.scale = Vector2.ONE
			Bullet.explosion_size = rng.randf_range(1.0, 5.0)
			Bullet.velocity = Vector2.ZERO
			Bullet.z_index = 1
			get_parent().add_child(Bullet)
			explosion_interval = rng.randf_range(0.0, 0.2)
			explosion_time -= delta
		if explosion_interval > 0:
			explosion_interval -= delta
		if explosion_time <= 0:
			end()
	else:
		modulate.r = 1.0
		modulate.g = 1.0
		modulate.b = 1.0
	
	if $Shield.modulate.a > 0.0:
		$Shield.modulate.a -= delta
	for body in $Area2D.get_overlapping_bodies():
		if visible:
			if body.is_in_group("Player"):
				end()
				
			if body.is_in_group("Bullet"):
				if body.bullet_type == "Normal" or body.bullet_type == "Big":
					body.queue_free()
					$Shield.modulate.a = 1.0
				elif body.bullet_type == "Rocket" and body.exploding == false:
					body.explode()
					exploding = true
					explosion_time = 2
					$Shield.modulate.a = 1.0
				elif body.bullet_type == "Blast":
					exploding = true
					explosion_time = 2
			
	if (Input.is_action_just_pressed("shoot") and $"../Credits".visible) or Input.is_action_just_pressed("restart"):
		$"../Player".acceleration = 1750.0
		$"../Player".max_speed = 20000.0
		$"../Player".rotation_speed = 0.08
		$"../Player".health = 3.0
		$"../Player".iframes = 2.5
		$"../Player".reload_speed = 0.5
		$"../Player".bullet_speed = 1200.0
		$"../Player".bullet_range = 1.5
		$"../Player".starting_health = 3.0
		$"../Player".damage = 1.0
		$"../Player".bullet_size = 1.0
		$"../Player".friction = 0.96
		$"../Player".backwards_multiplier = 0.0
		$"../Player".rockets = 0
		$"../Player".rocket_reload_speed = 7.5
		$"../Player".god_mode = []
		$"../Player".lightning = 0
		$"../Player".lightning_reload_speed = 5.0
		$"../Player".weapon = "Normal"
		$"../Player".ramming = 2.0
		$"../Player".pierce = 1.0
		$"../Player".destruction = false
		$"../Player".reload = 0
		$"../Player".rocket_reload = 0
		$"../Player".lightning_reload = 0
		$"../Player".invincibility = 0
		$"../Player".rot_speed = 0
		
		$"../Black".modulate.a = 0
		visible = false
		$EarthSprite.play("SPIN")
		get_parent().irreleavent = false
		get_node("../Black").modulate.a = 0
		credits = false
		get_node("../Credits").visible = 0
		$"../Player".position = Vector2(864, 486)
		$"../Sign".visible = true
		$"../Sign/Upg1".visible = false
		$"../Sign/Upg1".scale = Vector2(1, 1)
		$"../Sign/Upg2".visible = false
		$"../Sign/Upg2".scale = Vector2(1, 1)
		$"../Sign/Choose".visible = false
		$"../Sign/You Died".visible = false
		$"../Sign/Progress".visible = false
		$"../Sign/Checkpoint".visible = false
		$"../Sign/Press Space".visible = true
		$"../UI".visible = true
		visible = false
		$"../Sign".upgrades = [null, null]
		$"../Sign".selected = 0
		$"../Asteroids".visible = true
		for asteroid in $"../Asteroids".get_children():
			asteroid.queue_free()
		for thing in get_parent().get_children():
			if thing.is_in_group("Bullet"):
				thing.queue_free()
		get_parent().time = 0
		get_parent().level = 0
		get_parent().fighting = false
		get_parent().asteroidsDestroyed = 0
		get_parent().asteroidsSpawned = 0
		get_parent().timeElapsed = 0
		get_parent().bossAsteroidsDestroyed = 0
		get_parent().minibossAsteroidsDestroyed = 0
		get_parent().bossDamageDealt = 0
		get_parent().section = 0
		get_parent().stupidTime = 0
		get_parent().irreleavent = false
		$"../Sign".possible_upgrades = {
"Health":[0, "ADurable Hull", "BTitanium Armor", "SPACESHIP used HARDEN!", "Invincible. Impenetrable. Impervious, even."],
"Reload":[0, "CRapid Fire", "DMinigun", "It costs $400,000 to fire this weapon, for 12 seconds.", "A laser beam of metal."],
"Damage":[0, "ELarger Barrels", "FPlasma Blaster", "More gun is always the answer.", "Eats through the health of the tankiest asteroids."],
"Range":[0, "GMuzzle Velocity", "HSniper Shells", "Cuts through asteroids like bullets through... asteroids.", "One shot, one kill!"],
"Movement":[0, "IReverse Thrusters", "JSupercharged Engine", "I couldn't think of a good tooltip.", "2fast4u"],
"Rockets":[0, "KRocket Launcher", "LMissile Volley", "Kaboom, baby!", "Now I am become death, destroyer of worlds."],
"Bomb":[0, "MElectric Blast", "NTesla Bomb", "Shocking.", "Toasty!"],
}
		get_parent().savedStats = [0, 1750.0, 20000.0, 40.0, 400.0, 3.0, 2.5, 0.5, 1200.0, 1.5, 3.0, 1.0, 1.0, 0.96, 0.95, 0.0, 0, 7.5, 0, 5.0, "Normal", 2.0, 1.0, false, [0, 0, 0, 0, 0, 0, 0]]

func end():
	position = Vector2(864, 486)
	$"../Black".modulate.a = 1.0
	$"../Credits".visible = true
	credits = true
	$"../Player".acceleration = 1750.0
	$"../Player".max_speed = 20000.0
	$"../Player".rotation_speed = 0.08
	$"../Player".health = 3.0
	$"../Player".iframes = 2.5
	$"../Player".reload_speed = 0.5
	$"../Player".bullet_speed = 1200.0
	$"../Player".bullet_range = 1.5
	$"../Player".starting_health = 3.0
	$"../Player".damage = 1.0
	$"../Player".bullet_size = 1.0
	$"../Player".friction = 0.96
	$"../Player".backwards_multiplier = 0.0
	$"../Player".rockets = 0
	$"../Player".rocket_reload_speed = 7.5
	$"../Player".god_mode = []
	$"../Player".lightning = 0
	$"../Player".lightning_reload_speed = 5.0
	$"../Player".weapon = "Normal"
	$"../Player".ramming = 2.0
	$"../Player".pierce = 1.0
	$"../Player".destruction = false
	$"../Player".reload = 0
	$"../Player".rocket_reload = 0
	$"../Player".lightning_reload = 0
	$"../Player".invincibility = 0
	$"../Player".rot_speed = 0
	$"../Sign".possible_upgrades["Health"][0] = 0
	$"../Sign".possible_upgrades["Reload"][0] = 0
	$"../Sign".possible_upgrades["Damage"][0] = 0
	$"../Sign".possible_upgrades["Range"][0] = 0
	$"../Sign".possible_upgrades["Movement"][0] = 0
	$"../Sign".possible_upgrades["Rockets"][0] = 0
	$"../Sign".possible_upgrades["Bomb"][0] = 0
	get_parent().savedStats = [0, 1750.0, 20000.0, 0.08, 3.0, 2.5, 0.5, 1200.0, 1.5, 3.0, 1.0, 1.0, 0.96, 0.95, 0.0, 0, 7.5, 0, 5.0, "Normal", 2.0, 1.0, false, [0, 0, 0, 0, 0, 0, 0]]
