extends Node3D

@onready var manager = $".."
@onready var p1 = $p1Light
@onready var p2 = $p2Light

func trocar_turno(player):
	if player == 1:
		esconder_luz(p2)
		mostrar_luz(p1)
	else:
		esconder_luz(p1)
		mostrar_luz(p2)

func mostrar_luz(luz: Light3D):
	if not luz: return
	
	luz.visible = true
	var tween = get_tree().create_tween()
	tween.tween_property(luz, "intensidade_base", 70.0, 0.5)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_OUT)

func esconder_luz(luz: Light3D):
	if not luz: return
	
	var tween = get_tree().create_tween()
	tween.tween_property(luz, "intensidade_base", 0.0, 0.5)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_IN)

	tween.tween_callback(func(): luz.visible = false)
