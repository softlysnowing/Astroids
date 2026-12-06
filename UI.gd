extends RichTextLabel

var goal = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	var main = get_tree().root.get_child(0)
	var prepared_text
	if main.level == 100:
		prepared_text = "Health: " + str(get_node("../Player").health) + "\nLevel: Done!\n"
	else:
		prepared_text = "Health: " + str(get_node("../Player").health) + "\nLevel: " + str(main.level) + "\n"
	
	if main.level == 0 or (not main.fighting and not main.paused):
		text = prepared_text + "Goal: --/--"
	elif main.level == 1:
		text = prepared_text + "Asteroids Destroyed: " + str(main.asteroidsDestroyed) + "/15"
	elif main.level == 2:
		text = prepared_text + "Asteroids Destroyed: " + str(main.asteroidsDestroyed) + "/10"
	elif main.level == 3:
		var centiseconds = int(int(round(main.timeElapsed)) % 100)
		var seconds = int(int((round(main.timeElapsed) - centiseconds) / 100) % 60)
		var minutes = int((round(main.timeElapsed) - seconds * 100 - centiseconds) / 6000)
		centiseconds = str(centiseconds)
		seconds = str(seconds)
		minutes = str(minutes)
		if len(centiseconds) == 1:
			centiseconds = "0" + centiseconds
		if len(str(seconds)) == 1:
			seconds = "0" + seconds
		text = prepared_text + "Time Elapsed: " + minutes + ":" + seconds + "." + centiseconds + "/0:30"
	elif main.level == 4:
		text = prepared_text + "Damage Dealt: " + str(snapped(main.bossDamageDealt, 0.1)) + "/25"
	elif main.level == 5:
		text = prepared_text + "Asteroids Destroyed: " + str(main.asteroidsDestroyed) + "/40"
	elif main.level == 6:
		var centiseconds = int(int(round(main.timeElapsed)) % 100)
		var seconds = int(int((round(main.timeElapsed) - centiseconds) / 100) % 60)
		var minutes = int((round(main.timeElapsed) - seconds * 100 - centiseconds) / 6000)
		centiseconds = str(centiseconds)
		seconds = str(seconds)
		minutes = str(minutes)
		if len(centiseconds) == 1:
			centiseconds = "0" + centiseconds
		if len(str(seconds)) == 1:
			seconds = "0" + seconds
		text = prepared_text + "Time Elapsed: " + minutes + ":" + seconds + "." + centiseconds + "/0:45"
	elif main.level == 7:
		text = prepared_text + "Minibosses Destroyed: " + str(main.minibossAsteroidsDestroyed) + "/4"
	elif main.level == 8:
		text = prepared_text + "Asteroids Destroyed: " + str(main.asteroidsDestroyed) + "/40"
	elif main.level == 9:
		text = prepared_text + "Asteroids Destroyed: " + str(main.asteroidsDestroyed) + "/10"
	elif main.level == 10:
		var centiseconds = int(int(round(main.timeElapsed)) % 100)
		var seconds = int(int((round(main.timeElapsed) - centiseconds) / 100) % 60)
		var minutes = int((round(main.timeElapsed) - seconds * 100 - centiseconds) / 6000)
		centiseconds = str(centiseconds)
		seconds = str(seconds)
		minutes = str(minutes)
		if len(centiseconds) == 1:
			centiseconds = "0" + centiseconds
		if len(str(seconds)) == 1:
			seconds = "0" + seconds
		text = prepared_text + "Time Elapsed: " + minutes + ":" + seconds + "." + centiseconds + "/0:30"
	elif main.level == 11:
		text = prepared_text + "Asteroids Destroyed: " + str(main.asteroidsDestroyed) + "/20"
	elif main.level == 12:
		text = prepared_text + "Minibosses Destroyed: " + str(main.minibossAsteroidsDestroyed) + "/5"
