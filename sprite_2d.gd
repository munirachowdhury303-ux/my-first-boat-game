extends Sprite2D

var speed = 300
var points = 0
var is_girl = false
@onready var person = $"../Person"

func _ready():
	modulate = Color.WHITE
	spawn_person()

func _process(delta):
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta

	if position.distance_to(person.position) < 80:
		if is_girl:
			points += 10
			print("Meye tulso! 10 point. Total: ", points)
		else:
			points += 5
			print("Chele tulso! 5 point. Total: ", points)
		spawn_person()

func spawn_person():
	is_girl = randi() % 2 == 0

	if is_girl:
		person.modulate = Color(1, 0.4, 0.8)
	else:
		person.modulate = Color.GREEN

	person.position = Vector2(randf_range(100, 1000), randf_range(100, 550))
