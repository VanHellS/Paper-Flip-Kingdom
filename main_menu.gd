extends Control

func _on_tombol_play_pressed():
	get_tree().change_scene_to_file("res://main.tscn")

func _on_tombol_credits_pressed():
	get_tree().change_scene_to_file("res://credits.tscn")

func _on_tombol_quit_pressed():
	get_tree().quit()
