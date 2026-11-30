class_name PartyMemberState
extends RefCounted

var data: CharacterData
var level: int = 1
var current_exp: int = 0

var current_hp: int
var current_mp: int
var is_defending: bool = false

# Maps EquipmentData.Slot -> EquipmentData (or null)
var equipped: Dictionary = {
	GenericData.Slot.WEAPON: null,
	GenericData.Slot.SHIELD: null,
	GenericData.Slot.HELMET: null,
	GenericData.Slot.ARMOR: null,
	GenericData.Slot.ACCESSORY: null,
}

func _init(character_data: CharacterData, character_level: int = 1) -> void:
	data = character_data
	level = character_level
	current_hp = get_max_hp()
	current_mp = get_max_mp()

func get_max_hp() -> int:
	return data.base_health + int(round((level - 1) * data.health_growth))

func get_max_mp() -> int:
	return data.base_mana + int(round((level - 1) * data.mana_growth))

func get_total_atk() -> int:
	var total := data.base_physical_attack + int(round((level - 1) * data.physical_attack_growth))
	for gear: EquipmentData in equipped.values():
		if gear != null:
			total += gear.atk_bonus
	return total

func get_total_def() -> int:
	var total := data.base_physical_defense + int(round((level - 1) * data.physical_defense_growth))
	for gear: EquipmentData in equipped.values():
		if gear != null:
			total += gear.def_bonus
	return total

func equip(gear: EquipmentData) -> EquipmentData:
	var previous: EquipmentData = equipped[gear.slot]
	equipped[gear.slot] = gear
	return previous # Return old gear so inventory can re-add it

func is_alive() -> bool:
	return current_hp > 0
