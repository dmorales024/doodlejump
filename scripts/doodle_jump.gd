extends Node2D

#@onready var platform: AnimatableBody2D = $Platform
@export var static_platform_scene: PackedScene
@onready var doodle: CharacterBody2D = $Doodle

@export var platforms_to_generate = 10
@export var min_x_distance = 50
@export var max_x_distance = 200
@export var min_y_distance = 10
@export var max_y_distance = 20

var last_platform_y: float

func _ready():
	# Initialize the random number generator
	randomize()
	
	# Get the initial position of the first platform
	# You could place the first one manually
	last_platform_y = get_platform_start_position()

	# Generate the initial set of platforms
	for i in platforms_to_generate:
		generate_platform()

func _process(delta):
	# Check if the player has gone high enough to need new platforms
	# The player's y position is measured from the top of the screen (0)
	# downwards, so we check if the player's y is less than a certain threshold
	# For a Doodle Jump game, you'd want to check the y position of the camera or a
	# "platform spawn point" to see when to create new platforms.
	# A simple approach is to check the player's height.
	if doodle and doodle.global_position.y < last_platform_y - 500:
		generate_platform()

func generate_platform():
	var new_platform = static_platform_scene.instantiate()
	
	# Generate a new random x position.
	var new_x = randf_range(min_x_distance, max_x_distance)
	
	# Randomly make it negative or positive
	if randi() % 2 == 0:
		new_x = -new_x
	
	# Ensure the new platform is within the screen bounds
	var screen_width = get_viewport().size.x
	print("Screen width", screen_width)
	new_x = clamp(new_x + new_platform.global_position.x, new_platform.get_node("Sprite2D").get_rect().size.x / 2, screen_width - new_platform.get_node("Sprite2D").get_rect().size.x / 2)
	
	# Generate a new random y position.
	var new_y = last_platform_y - randf_range(min_y_distance, max_y_distance)
	
	new_platform.position = Vector2(new_x, new_y)
	
	add_child(new_platform)
	print("Added new platform!")
	last_platform_y = new_y

func get_platform_start_position():
	# A function to return a starting position for the platforms.
	# This could be the position of an initial platform placed in the scene
	return 5
