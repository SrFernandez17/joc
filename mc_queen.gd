extends CharacterBody2D
var velocitat:float = 0
var direccio: Vector2=Vector2(1,0)
var acceleracio: float = 100
var puntuació: float = 0


var velocitat_gir:float = 115

func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("Esquerra"):
		direccio = direccio.rotated(-deg_to_rad(velocitat_gir)*delta)
	if Input.is_action_pressed("Dreta"):
		direccio = direccio.rotated(deg_to_rad(velocitat_gir)*delta)
	if Input.is_action_pressed("Amunt"):
		velocitat += acceleracio*delta
	if Input.is_action_pressed("Avall"):
		velocitat -= acceleracio*delta*10
	if velocitat >= 400:
		acceleracio = 0
	if velocitat < 400: 
		acceleracio = 100
	
	
	$Sprite2D.rotation = direccio.angle()
	velocity = direccio*velocitat
	
	move_and_slide()
	
