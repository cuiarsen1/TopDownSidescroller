extends State

func enter():
	var anim_sprite = get_anim_sprite()
	if anim_sprite:
		anim_sprite.play(Player.ANIM_WALK)

func physics_update(_delta):
	var input_direction = actor.get_input_direction()
	actor.velocity = input_direction * actor.speed

	if Input.is_action_just_pressed("attack_light"):
		emit_signal("transitioned", "PlayerAttack")
		return

	if input_direction.x == 0 && input_direction.y == 0:
		emit_signal("transitioned", "PlayerIdle")
		return
