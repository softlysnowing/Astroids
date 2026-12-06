extends Node2D
var upgrades = [null, null]
var possible_upgrades = {
"Health":[0, "ADurable Hull", "BTitanium Armor", "SPACESHIP used HARDEN!", "Invincible. Impenetrable. Impervious, even."],
"Reload":[0, "CRapid Fire", "DMinigun", "It costs $400,000 to fire this weapon, for 12 seconds.", "A laser beam of metal."],
"Damage":[0, "ELarger Barrels", "FPlasma Blaster", "More gun is always the answer.", "Now That's a Lotta Damage!"],
"Range":[0, "GMuzzle Velocity", "HSniper Shells", "Cuts through asteroids like bullets through... asteroids.", "One shot, one kill!"],
"Movement":[0, "IReverse Thrusters", "JSupercharged Engine", "I couldn't think of a good tooltip.", "2fast4u"],
"Rockets":[0, "KRocket Launcher", "LMissile Volley", "Kaboom, baby!", "Now I am become death, destroyer of worlds."],
"Bomb":[0, "MElectric Blast", "NTesla Bomb", "Shocking.", "Toasty!"],
}
var selected = 0
var delay = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	visible = true
	$Upg1.visible = false
	$Upg1.scale = Vector2(1, 1)
	$Upg2.visible = false
	$Upg2.scale = Vector2(1, 1)
	$Choose.visible = false
	$"You Died".visible = false
	$Progress.visible = false
	$Checkpoint.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if delay > 0:
		delay -= delta
	#print(get_parent().paused, get_parent().fighting)
	if Input.is_action_just_pressed("shoot") and not $Upg1.visible and not get_parent().fighting and delay <= 0 and not get_parent().paused:
		visible = false
		get_parent().level += 1
		get_parent().time = 0
		get_parent().fighting = true
		get_parent().asteroidsDestroyed = 0
		get_parent().asteroidsSpawned = 0
		get_parent().timeElapsed = 0
		get_parent().bossAsteroidsDestroyed = 0
		get_parent().minibossAsteroidsDestroyed = 0
		get_parent().bossDamageDealt = 0
		$"../Player".health = $"../Player".starting_health
	if Input.is_action_just_pressed("turn_left") and selected == 0 and $Upg1.visible and visible and not get_parent().paused:
		selected = 1
		$Upg1.scale = Vector2(1.5, 1.5)
	if Input.is_action_just_pressed("turn_right") and selected == 0 and $Upg1.visible and visible and not get_parent().paused:
		selected = 2
		$Upg2.scale = Vector2(1.5, 1.5)
	elif Input.is_action_just_pressed("turn_left") or Input.is_action_just_pressed("turn_right") and selected != 0 and $Upg1.visible and visible:
		if selected == 1:
			selected = 2
			$Upg1.scale = Vector2(1, 1)
			$Upg2.scale = Vector2(1.5, 1.5)
		elif selected == 2:
			selected = 1
			$Upg2.scale = Vector2(1, 1)
			$Upg1.scale = Vector2(1.5, 1.5)
	if Input.is_action_just_pressed("shoot") and selected != 0 and $Upg1.visible and visible:
		if delay <= 0:
			visible = false
			upgrade(upgrades[selected - 1])
			get_parent().level += 1
			get_parent().time = 0
			get_parent().fighting = true
			get_parent().asteroidsDestroyed = 0
			get_parent().minibossAsteroidsDestroyed = 0
			get_parent().timeElapsed = 0
			get_parent().bossAsteroidsDestroyed = 0
			get_parent().asteroidsSpawned = 0
			$"../Player".health = $"../Player".starting_health


func _upg1_mouse_entered():
	if selected == 0:
		$Upg1.scale = Vector2(1.5, 1.5)
		selected = 1

func _upg1_mouse_exited():
	if selected == 1:
		$Upg1.scale = Vector2(1, 1)
		selected = 0

func _upg2_mouse_entered():
	if selected == 0:
		$Upg2.scale = Vector2(1.5, 1.5)
		selected = 2

func _upg2_mouse_exited():
	if selected == 2:
		$Upg2.scale = Vector2(1, 1)
		selected = 0

func _upg1_button_down():
	$"Upg1".scale = Vector2(1, 1)

func _upg1_button_up():
	if delay <= 0:
		visible = false
		upgrade(upgrades[0])
		get_parent().level += 1
		get_parent().time = 0
		get_parent().fighting = true
		get_parent().asteroidsDestroyed = 0
		get_parent().minibossAsteroidsDestroyed = 0
		get_parent().timeElapsed = 0
		get_parent().bossAsteroidsDestroyed = 0
		get_parent().asteroidsSpawned = 0
		$"../Player".health = $"../Player".starting_health

func _upg2_button_down():
	$"Upg2".scale = Vector2(1, 1)

func _upg2_button_up():
	if delay <= 0:
		visible = false
		upgrade(upgrades[1])
		get_parent().level += 1
		get_parent().time = 0
		get_parent().fighting = true
		get_parent().asteroidsDestroyed = 0
		get_parent().minibossAsteroidsDestroyed = 0
		get_parent().timeElapsed = 0
		get_parent().bossAsteroidsDestroyed = 0
		get_parent().asteroidsSpawned = 0
		$"../Player".health = $"../Player".starting_health

func upgrade(upg):
	var Player = $"../Player"
	if upg == null:
		pass
	else:
		possible_upgrades[upg][0] += 1
	
	if upg == "Health":
		#  starting_health = 3, Iframes = 2.5
		Player.starting_health += 2
		Player.iframes += 1
		Player.ramming = 3
		if possible_upgrades[upg][0] == 2:
			Player.iframes += 1.5
			Player.ramming = 5
	elif upg == "Reload":
		# reload_speed = 0.5
		if possible_upgrades[upg][0] == 1:
			Player.reload_speed /= 1.5
			Player.bullet_range *= 0.75
		else:
			Player.reload_speed /= 2
			Player.damage /= 1.25
			Player.bullet_range *= 0.75
	elif upg == "Damage":
		# damage = 1, bullet size = 1, reload_speed = 0.5
		if possible_upgrades[upg][0] == 1:
			Player.damage *= 2
			Player.bullet_size = 2
			Player.reload_speed *= 1.1
			Player.bullet_speed *= 0.94444444444444444444444444444444444444444444444444444444
		else:
			Player.damage *= 2
			Player.bullet_speed *= 0.9
			Player.bullet_size = 4
			Player.reload_speed *= 1.2
			Player.weapon = "Big"
	elif upg == "Range":
		# bullet_speed = 1200, bullet_range = 1.5
		if possible_upgrades[upg][0] == 1:
			Player.damage *= 1.2
			Player.bullet_speed *= 1.5
			Player.bullet_range *= 1.6666666666666666666666666666666666666666
			Player.pierce = 2
		else:
			Player.damage *= 1.2
			Player.bullet_speed *= 1.277777777777777777777777777777777777777777777777777777777777777777777777777777777777777777
			Player.bullet_range *= 1.2
			Player.pierce = 4
	elif upg == "Movement":
		# max_speed = 20000, acceleration = 1750, friction = 0.95, rotation_acceleration = 45, max_rotation_speed = 450, rotation_friction = 0.9
		if possible_upgrades[upg][0] == 1:
			Player.acceleration = 2500
			Player.max_speed = 30000
			Player.friction = 0.95
			Player.rotation_speed = 0.12
			Player.backwards_multiplier = 0.75
			Player.starting_health += 1
		else:
			Player.starting_health += 1
			Player.acceleration = 6500
			Player.max_speed = 1200000
			Player.friction = 0.8
			Player.rotation_speed = 0.15
			Player.backwards_multiplier = 1.0
			if possible_upgrades["Health"][0] < 1:
				Player.destruction = true
	elif upg == "Rockets":
		# rockets = 0, rocket_reload_speed = 400
		if possible_upgrades[upg][0] == 1:
			Player.get_node("Rocket").visible = true
		else:
			Player.rocket_reload_speed = 10
		Player.rockets = possible_upgrades[upg][0]
	elif upg == "Bomb":
		Player.lightning = possible_upgrades[upg][0]
		Player.get_node("Lightning").speed_scale = Player.lightning + 1
		if possible_upgrades[upg][0] == 1:
			Player.get_node("Lightning").visible = true
		else:
			Player.lightning_reload += 1
