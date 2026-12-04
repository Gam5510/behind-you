extends Control

@onready var label: RichTextLabel = $RichTextLabel


func _ready() -> void:
	label.text= "You are an [color=#d02a2a]adult[/color]. You [color=#d02a2a]moved abroad[/color] a long time ago...\n"
	await get_tree().create_timer(5.0).timeout
	
	label.text= "But every night you dream about your [color=#d02a2a]house[/color].\n"
	await get_tree().create_timer(5.0).timeout
	label.text= "The [color=#d02a2a]shadows[/color] are all the nights you couldn't let go."
	await get_tree().create_timer(5.0).timeout
	label.text= "You haven't called your [color=#d02a2a]mother[/color] for months."
	await get_tree().create_timer(5.0).timeout
	label.text= "The past is [color=#d02a2a]behind you[/color], but your [color=#d02a2a]mother[/color] is not."
	await get_tree().create_timer(5.0).timeout
	label.text=""
	await get_tree().create_timer(1.5).timeout
	label.text= "[font_size=64][color=#d02a2a]Call her.[/color][/font_size]"
	await get_tree().create_timer(4.0).timeout
	label.text="""[color=#d02a2a]BEHIND YOU[/color]
Code
Fazliddin

Art
Milana

Font
m6x11 by Daniel Linssen

Made for Harvest Game Jam
Hack Club

Thank you for playing :) """
	
