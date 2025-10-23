class_name Player extends CharacterBody2D


@export var SPEED = 300.0
@export var JUMP_VELOCITY = -500.0
@export var JUMP_LIMITER = 0.35
@export var GRAVITY = ProjectSettings.get("physics/2d/default_gravity") * 1.5


var first_jump := true
var direction := Vector2.RIGHT
