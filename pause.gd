extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	var player = $"../Player"
	$"Player Sprite/Lightning".visible = bool(player.lightning) and get_parent().paused
	$"Player Sprite/Rocket".visible = bool(player.rockets) and get_parent().paused
	$"Player Sprite/Weapon".animation = player.weapon
	var dict = {0:"None", 1:"Basic", 2:"Advanced"}
	$UI.text = $"../UI".text + "\nDamage: " + str(snapped(player.damage, 0.01)) + "\nReload: " + str(snapped(player.reload_speed, 0.01)) + "s\nBullet Speed: " + str(snapped(player.bullet_speed / 60, 0.01)) + " pxls/s\nBullet Range: " + str(snapped(player.bullet_speed / 60 * player.bullet_range, 0.01)) + " pixels\nMax Speed: " + str(snapped(player.max_speed / 60, 0.01)) + " pxls/s\nRockets: " + dict[player.rockets] + "\nLightning: " + dict[player.lightning]
