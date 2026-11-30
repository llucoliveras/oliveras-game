class_name EnemyData
extends EntityData

@export_group("Drops")
@export var amount_of_gold_dropped: int
@export var amount_of_exp_dropped: int
@export var item_drops: Array[DropEntry]
@export var sprite_texture: Texture
@export var behaviour_type: GenericData.BEHAVIOUR_TYPE
