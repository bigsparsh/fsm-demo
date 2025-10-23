class_name PlayerState extends State

var states_map = {
	&"idle": &"Idle",
	&"walk": &"Walk",
	&"jump": &"Jump",
	&"fall": &"Fall",
	&"attack": &"Attack",
	&"wall_grab": &"WallGrab",
	&"wall_jump": &"WallJump",
	&"dash": &"Dash"
}
var player: Player

func _ready() -> void:
	await owner.ready
	player = owner as Player
	assert(player != null, "The PlayerState state type must be used only in the player scene. It needs the owner to be a player node")
