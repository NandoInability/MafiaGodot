extends Node

# Sinal emitido quando a sequência de diálogos termina.
signal dialogue_finished
var dialogue_ui_instance: CanvasLayer

# Fila de diálogos para exibir.
var dialogue_queue: Array[String] = []

func _ready() -> void:
	# Carrega a cena da UI de diálogo e a mantém pronta para uso.
	#var dialogue_ui_scene: PackedScene = preload("res://dialogue_ui.tscn")
	#dialogue_ui_instance = dialogue_ui_scene.instantiate()
	# Adicionamos como filho do próprio manager para que ele exista na árvore de cenas.
	add_child(dialogue_ui_instance)
	dialogue_ui_instance.hide() # Começa escondido

func start_dialogue(lines: Array[String]) -> void:
	if lines.is_empty():
		return

	dialogue_queue = lines.duplicate() # Copia as linhas para a nossa fila
	_show_next_line()
	dialogue_ui_instance.show()

func _unhandled_input(event: InputEvent) -> void:
	# Se a caixa de diálogo estiver visível e o jogador pressionar "Enter" ou "Espaço"...
	if dialogue_ui_instance.visible and event.is_action_pressed("ui_accept"):
		get_tree().get_root().set_input_as_handled() # Impede que o clique/tecla afete o jogo
		_show_next_line()

func _show_next_line() -> void:
	if dialogue_queue.is_empty():
		dialogue_ui_instance.hide()
		dialogue_finished.emit() # Avisa que o diálogo acabou
		return
	
	var text_label: Label = dialogue_ui_instance.find_child("Label")
	if text_label:
		text_label.text = dialogue_queue.pop_front() # Pega a próxima linha e a exibe
