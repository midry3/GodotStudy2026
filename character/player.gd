extends CharacterBody2D
signal jumped
signal died

enum State {
	DIED,
	IDLE, # 速度0
	RUN, # 床についててx方向に速度ある
	JUMP # y方向に速度あり
}

@onready var anim := $AnimatedSprite2D

const G := 2000 # 重力加速度
const JUMP_SPEED := -1000
const Y_LIMIT := 1280

var current_state: State

var speed := 800

func _ready():
	enter_idle()

func _input(event):
	if current_state == State.DIED: return
	# キー入力
	# コメントアウト
	velocity.x = speed * Input.get_axis("left", "right")

	if event.is_action_pressed("jump"):
		jump()

func _physics_process(delta):
	velocity.y += G * delta # 加速度 × 時間
	move_and_slide()
	
	if global_position.y > Y_LIMIT:
		die()
	
	if velocity.x < 0:
		anim.flip_h = true
	elif 0 < velocity.x:
		anim.flip_h = false
	if velocity.length() == 0 and current_state != State.IDLE:
		enter_idle()
	if velocity.x != 0 and is_on_floor() and current_state != State.RUN:
		enter_run()

func die() -> void:
	enter_died()
	died.emit()

func jump() -> void:
	if (current_state == State.IDLE or current_state == State.RUN):
		velocity.y += JUMP_SPEED
		enter_jump()
		jumped.emit()
		# ジャンプアニメーション

func enter_died() -> void:
	current_state = State.DIED

func exit_died() -> void:
	pass

func enter_idle() -> void:
	current_state = State.IDLE
	
	velocity = Vector2.ZERO
	anim.play("idle")

func exit_idle() -> void:
	pass

func enter_run() -> void:
	current_state = State.RUN
	
	anim.play("run")

func exit_run() -> void:
	pass

func enter_jump() -> void:
	current_state = State.JUMP

func exit_jump() -> void:
	pass
