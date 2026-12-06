extends StaticBody2D
var rng = RandomNumberGenerator.new()
var rotation_velocity = 0
var velocity = Vector2.ZERO
@export var health = 1.0
var begin_health = 1.0
var split = 1.0
var screen_size
var dead = false
var exploding = false
var splitting = 0
var generation = 0
var max_generation = 0
var size_list = null
var splitting_list = null
var health_list = null
var sprite_list = null
var asteroid_path = preload("res://Asteroid.tscn")
var asteroid_sprite = 7
var boss = 0
var explosive = 0
var recently_collided = []
var rocket_invulnerable = 0
var invulnerable = 0
var special = false

# Called when the node enters the scene tree for the first time.
func _ready():
	invulnerable = 0.5
	rotation_velocity = rng.randf_range(-6, 6)
	screen_size = get_viewport_rect().size
	if splitting or special:
		rocket_invulnerable = 1.0
		if size_list:
			scale = Vector2(size_list[generation], size_list[generation])
		if splitting_list:
			splitting = splitting_list[generation]
		if health_list:
			health = health_list[generation]
		if sprite_list:
			asteroid_sprite = sprite_list[generation]
	begin_health = health
	$Health.visible = begin_health != 1
	get_node("Area2D/Explosion").disabled = true
	$AnimatedSprite2D.play("Base" + str(asteroid_sprite))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var main = get_parent().get_parent()
	invulnerable -= delta * int(not main.paused)
	rocket_invulnerable -= delta * int(not main.paused)
	if not dead and health > 0:
		$Health.text = str(snapped(health, 0.1))
	rotation += rotation_velocity * delta * int(not main.paused)
	position += velocity * delta * int(not main.paused)
	if position.x > screen_size.x:
		position.x = 0
	if position.x < 0:
		position.x = screen_size.x
	if position.y > screen_size.y:
		position.y = 0
	if position.y < 0:
		position.y = screen_size.y
	if health <= 0 and not dead:
		recently_collided = []
		$Health.visible = false
		$AnimatedSprite2D.play("Explode" + str(asteroid_sprite))
		if boss == 2:
			main.bossAsteroidsDestroyed += 1
		elif boss:
			main.minibossAsteroidsDestroyed += 1
		else:
			main.asteroidsDestroyed += 1
		dead = true
		if special and generation < max_generation:
			for i in range(8):
				var Asteroid = asteroid_path.instantiate()
				Asteroid.global_position = global_position
				Asteroid.splitting = splitting
				Asteroid.special = special
				Asteroid.generation = generation + 1
				Asteroid.max_generation = max_generation
				Asteroid.velocity = Vector2(sin(i * PI * (1.0 / 3.0)) * 240, cos(i * PI * (1.0 / 3.0)) * 240)
				Asteroid.begin_health = begin_health
				Asteroid.health = begin_health
				Asteroid.asteroid_sprite = 2
				Asteroid.size_list = size_list
				Asteroid.splitting_list = splitting_list
				Asteroid.health_list = health_list
				Asteroid.sprite_list = sprite_list
				Asteroid.scale = scale
				Asteroid.explosive = 2
				add_sibling(Asteroid)
		elif splitting and generation < max_generation:
			for i in range(splitting):
				var Asteroid = asteroid_path.instantiate()
				Asteroid.global_position = global_position
				Asteroid.splitting = splitting
				Asteroid.generation = generation + 1
				Asteroid.max_generation = max_generation
				var speed_temp = rng.randf_range(180, 240)
				Asteroid.velocity = Vector2(sin(rng.randf_range(-PI,PI)) * speed_temp, cos(rng.randf_range(-PI,PI)) * speed_temp)
				Asteroid.begin_health = begin_health
				Asteroid.health = begin_health
				Asteroid.asteroid_sprite = asteroid_sprite
				Asteroid.size_list = size_list
				Asteroid.splitting_list = splitting_list
				Asteroid.health_list = health_list
				Asteroid.sprite_list = sprite_list
				Asteroid.scale = scale
				Asteroid.explosive = explosive
				add_sibling(Asteroid)
		if explosive:
			$AnimatedSprite2D.play("Explosion")
			scale = Vector2(explosive, explosive)
			exploding = true
			rotation_velocity = 0
			rotation = 0
			velocity = Vector2.ZERO
			get_node("Area2D/Explosion").disabled = false
	if dead and (($AnimatedSprite2D.animation.begins_with("Explode") and $AnimatedSprite2D.frame == 7) or ($AnimatedSprite2D.animation == "Explosion" and $AnimatedSprite2D.frame == 12)):
		queue_free()
		# Collision
	
	var not_real = []
	for recently_collided_body in recently_collided:
		if is_instance_valid(recently_collided_body):
			if not recently_collided_body in $Area2D.get_overlapping_bodies():
				not_real.append(recently_collided_body)
	
	for not_real_body in not_real:
		recently_collided.erase(not_real_body)
	for body in $Area2D.get_overlapping_bodies():
		if not exploding:
			if not is_instance_valid(body):
				break
			
			if body.is_in_group("Player") and not dead and not body in recently_collided:
				recently_collided.append(body)
				if body.velocity.length() >= body.max_speed * 0.9 and body.destruction:
					health -= body.damage * body.ramming * 2
				else:
					health -= body.damage * body.ramming
				if boss == 2:
					if body.velocity.length() >= body.max_speed * 0.9 and body.destruction:
						get_parent().get_parent().bossDamageDealt += body.damage * body.ramming * 2
					else:
						get_parent().get_parent().bossDamageDealt += body.damage * body.ramming * 2
				if body.invincibility <= 0:
					body.health -= 1
					body.invincibility = body.iframes
			elif body.is_in_group("Bullet") and not dead and body.age >= 0 and not body in recently_collided and (rocket_invulnerable <= 0 or body.bullet_type != "Rocket") and (invulnerable <= 0 or body.bullet_type == "Blast"):
				if body.bullet_type != "Lightning":
					health -= body.damage
					recently_collided.append(body)
					if boss == 2:
						get_parent().get_parent().bossDamageDealt += body.damage
					if (body.bullet_type == "Normal" or body.bullet_type == "Big") and body.pierce > 0:
						body.pierce -= 1
					elif body.bullet_type == "Rocket" and not body.exploding:
						body.explode()
						if explosive:
							health -= body.damage / 2
							if boss == 2:
								get_parent().get_parent().bossDamageDealt += body.damage / 2
		else:
			if body.is_in_group("Player"):
				if body.invincibility <= 0:
					body.health -= 1
					body.invincibility = body.iframes
			elif body.is_in_group("Bullet") and body.age >= 0 and not body in recently_collided:
				recently_collided.append(body)
				if (body.bullet_type == "Normal" or body.bullet_type == "Big") and body.pierce > 0:
					body.pierce -= 1
				elif body.bullet_type == "Rocket" and not body.exploding:
					body.explode()
