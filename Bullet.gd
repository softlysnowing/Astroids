extends AnimatableBody2D
var speed = 0
var screen_size
var max_age = 0
var age = 0
var damage = 0
var bullet_type = "Normal"
var initial_speed
var dead = false
var exploding = false
var explosion_size = 0
var target = null
var pierce = 1
var velocity = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = get_viewport_rect().size
	$AnimatedSprite2D.play(bullet_type)
	initial_speed = speed
	get_node("ExplosionCollision").disabled = true
	if bullet_type == "Blast":
		get_node("LightningCollision").disabled = false
	else:
		get_node("LightningCollision").disabled = true
	target = null

func dist(p, q):
	return ((p.x - q.x) ** 2 + (p.y - q.y) ** 2) ** 0.5

func vec2ang(vec):
	return atan2(vec[1], vec[0])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var main = get_parent()
	age += delta * int(not main.paused)
	visible = age >= 0
	if (age >= max_age and bullet_type != "Rocket") or pierce <= 0:
		queue_free()
	if max_age == -1 and bullet_type == "Rocket":
		explode()
	if not dead:
		if bullet_type != "Blast":
			position += Vector2((sin(rotation) * speed * delta * 1.5) + velocity.x * delta * 1.5, (cos(rotation) * -speed * delta * 1.5) + velocity.y * delta * 1.5) * int(not main.paused)
		else:
			scale += Vector2(speed * delta, speed * delta) * int(not main.paused)
			modulate.a = 1 - float(float(age) / float(max_age))
	if bullet_type == "Rocket" and speed < initial_speed * 10:
		speed *= 5 ** delta * int(not main.paused)
	if bullet_type == "Blast":
		if not main.paused:
			speed *= 54 * delta
	if position.x < 40:
		if bullet_type == "Rocket" and not dead:
			explode()
		elif position.x < 0 and bullet_type != "Rocket":
			position.x = screen_size.x
	if position.x > screen_size.x - 40:
		if bullet_type == "Rocket" and not dead:
			explode()
		elif position.x > screen_size.x and bullet_type != "Rocket":
			position.x = 0
	if position.y < 30:
		if bullet_type == "Rocket" and not dead:
			explode()
		elif position.y < 0 and bullet_type != "Rocket":
			position.y = screen_size.y
	if position.y > screen_size.y - 30:
		if bullet_type == "Rocket" and not dead:
			explode()
		elif position.y > screen_size.y and bullet_type != "Rocket":
			position.y = 0

func explode():
	scale = Vector2(explosion_size, explosion_size)
	exploding = true
	dead = true
	get_node("ExplosionCollision").disabled = false
	$AnimatedSprite2D.play("Explosion")
	await $AnimatedSprite2D.animation_finished
	queue_free()
