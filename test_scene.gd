extends Control


@onready var info: Label = $VBoxContainer/Info

var plugin

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.has_singleton("GodotAndroidPluginTemplate"):
		plugin = Engine.get_singleton("GodotAndroidPluginTemplate")
		info.text += "Found GodotAndroidPluginTemplate"
		
		plugin.userSayHello.connect(_on_user_say_hello)
		plugin.userPrintHello.connect(_on_user_print_hello)
	else:
		info.text += "Failed to find GodotAndroidPluginTemplate"
		printerr("Failed to find plugin")


func _on_hello_button_pressed() -> void:
	plugin.sayHello()


func _on_say_hello_button_pressed() -> void:
	var a = plugin.printHello()
	print(a)


func _on_user_say_hello(success: bool) -> void:
	info.text += "\n"
	if success:
		info.text += "\nSuccess SayHello"
	else:
		info.text += "\nFailed SayHello"


func _on_user_print_hello(some_text: String) -> void:
	info.text += "\n"
	info.text += some_text
