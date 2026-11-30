class_name EntityData
extends BaseData

@export_group("Experience")
@export var current_level: int
@export_exp_easing("positive_only") var level_experience_curve

@export_subgroup("Base Stats")
@export var base_health: int
@export var base_mana: int
@export var base_physical_attack: int
@export var base_physical_defense: int
@export var base_magical_attack: int
@export var base_magical_defense: int
@export var base_agility: int
@export_subgroup("Growth per Level")
@export var health_growth: int
@export var mana_growth: int
@export var physical_attack_growth: int
@export var physical_defense_growth: int
@export var magical_attack_growth: int
@export var magical_defense_growth: int
@export var agility_growth: int
