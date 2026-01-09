extends Node

var available_skins: Array[Dictionary] = [
	{
		"name": "Padrão",
		"path": "res://dice_skins/original.tres", 
		"icon": null 
	},
	{
		"name": "Ouro",
		"path": "res://dice_skins/gold.tres",
		"icon": null
	},
	{
		"name": "Glow",
		"path": "res://dice_skins/glow.tres",
		"icon": null
	},
	{
		"name": "Saphire",
		"path": "res://dice_skins/saphire.tres",
		"icon": null
	}
]

var selected_skin_indices: Array[int] = [0, 0, 0, 0, 0, 0]

# Função para pegar o MATERIAL real
func get_material_for_die(die_index: int) -> Material:
	var skin_index = selected_skin_indices[die_index]
	var data = available_skins[skin_index]
	
	# Carrega o recurso .tres do disco
	if ResourceLoader.exists(data["path"]):
		return load(data["path"])
	else:
		return null # Ou retorne um material padrão de erro
