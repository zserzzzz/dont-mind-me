extends Node

const LEVEL = preload("res://Scenes/Level/level.tscn")
const MAIN = preload("res://Scenes/main/main.tscn")

func load_main_scene():
	get_tree().change_scene_to_packed(MAIN)

func load_level_scene():
	get_tree().change_scene_to_packed(LEVEL)
