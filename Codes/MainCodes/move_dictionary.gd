extends Node


var md = {
	"stomp": ["stomp","Stomp","t_e_any","Stomp on the enemy doing damage.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-20],["e_0",0]]],["creature_ani",false,"a_0","_attack1"],["creature_move",true,"a_0",[["e_0",0],["e_0",0]]],["stat_change","bleed","e_0","a_0",[0,0,2,2,4,4]],["stat_change","health","e_0","a_0",[-4,-5,-6,-8]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"bite": ["bite","Bite","e_first","Bite the enemy, consuming their flesh.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-10],["e_0",0]]],["play_sound",false,"res://Audio/SoundEffects/zapsplat_food_apple_take_bite_eat_section_half_001_109166.mp3"],["creature_ani",true,"a_0","_attack2"],["stat_change","health","e_0","a_0",[-10]],["stat_change","health","a_0","a_0",[5]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"scratch": ["scratch","Scratch","t_e_any","Waste a bunch of time.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-5],["e_0",0]]],["creature_ani",true,"a_0","_attack1"],["stat_change","health","e_0","a_0",[-1,-2,-3]],["creature_ani",true,"a_0","_attack1"],["stat_change","health","e_0","a_0",[-2,-3,-4]],["creature_ani",true,"a_0","_attack1"],["stat_change","health","e_0","a_0",[-1,-2,-3]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],#waste a bunch of time
	"nibble": ["nibble","Nibble","e_first","Nibble the enemy using your poisonous teeth.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-5],["e_0",0]]],["play_sound",false,"res://Audio/SoundEffects/zapsplat_food_apple_take_bite_eat_section_half_001_109166.mp3"],["creature_ani",true,"a_0","_attack2"],["stat_change","health","e_0","a_0",[-1]],["stat_change","poison","e_0","a_0",[5,6,7,8]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"ground_pound": ["ground_pound","Ground Pound","t_e_any","Stomp the enemy into the ground stunning them.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",0],["e_0",0]]],["creature_ani",true,"a_0","_attack1"],["stat_change","health","e_0","a_0",[-6,-7,-8]],["stat_change","stun","e_0","a_0",[1]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	
	"laser": ["laser","Laser","t_e_any","Laser the enemy catching them on fire.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-10],["e_0",0]]],["creature_ani",true,"a_0","_attack_laser"],["stat_change","health","e_0","a_0",[-3,-4,-5,-7]],["stat_change","fire","e_0","a_0",[3,4]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"fry": ["fry","Fry","t_e_any","Light the first enemy on fire.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-10],["e_0",0]]],["creature_ani",true,"a_0","_attack_laser"],["stat_change","fire","e_0","a_0",[6,7,8]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	#"light_ablaze": [],
	"toxic_bubbles": ["toxic_bubbles","Toxic Bubbles","t_e_any","Blow toxic bubbles at the enemy.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-10],["e_0",0]]],["play_sound",false,"res://Audio/SoundEffects/zapsplat_food_eggs_boiling_in_pan_15909.mp3"],["creature_ani",true,"a_0","_bubble"],["stat_change","health","e_0","a_0",[-4,-5,-6]],["stat_change","poison","e_0","a_0",[4]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	#"water_bubbles": ["water_bubbles","Water Bubbles","t_e_any","Laser the enemy catching them on fire.",[["creature_ani",false,"a_0","_walk"]]],
	"ready": ["ready","Ready","t_e_any","Prepare and keep this creature in front.",[["creature_ani",true,"a_0","_selfbuff"],["stat_change","stun","a_0","a_0",[1]],["stat_change","defence","a_0","a_0",[4,5,6]]]],
	"sting": ["sting","Sting","t_e_any","Poison and bleed the enemy.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-5],["e_0",0]]],["creature_ani",true,"a_0","_attack2"],["stat_change","health","e_0","a_0",[-1,-1,-2]],["stat_change","bleed","e_0","a_0",[6,7,8,9]],["stat_change","poison","e_0","a_0",[2,3,4]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"flamethrower": ["flamethrower","Flamethrower","t_e_any","Blast the first creature with flames.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-12],["e_0",0]]],["creature_ani",true,"a_0","_attack_laser"],["stat_change","health","e_0","a_0",[-5,-6,-7]],["stat_change","fire","e_0","a_0",[4,5,6]],["stat_change","poison","a_0","a_0",[3,4,5]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	
	"restrain": ["restrain","Restrain","t_e_any","Stun and clear the status effects of the first enemy.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-16],["e_0",0]]],["creature_ani",true,"a_0","_attack2"],["stat_change","health","e_0","a_0",[-1]],["stat_change","bleed","e_0","a_0",-20],["stat_change","poison","e_0","a_0",-20],["stat_change","fire","e_0","a_0",-20],["stat_change","attack","e_0","a_0",-3],["stat_change","defence","e_0","a_0",-3],["stat_change","stun","e_0","a_0",[1]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	
	"squeak": ["squeak","Squeak","t_e_any","Cry for help.",[["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-20],["e_0",0]]],["play_sound",false,"res://Audio/SoundEffects/zapsplat_animals_rat_death_screech_003_72159.mp3"],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	
	"cheer_lead": ["cheer_lead","Cheer Lead","self","Give the creature behind this one a stat boost and move them to the front.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_1",-10],["ma_1",0]]],["creature_ani",true,"a_1","_allybuff"],["stat_change","health","a_1","a_0",[6,7,8]],["stat_change","attack","a_1","a_0",[1]],["stat_change","defence","a_1","a_0",[1]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"],["rotate_creatures","a"]]],
	"vacuum": ["vacuum","Vacuum","self","Remove fire, poison, and bleed from the creature behind this one.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_1",-10],["ma_1",0]]],["creature_ani",true,"a_1","_allybuff"],["stat_change","health","a_1","a_0",[2,3,4]],["stat_change","bleed","a_1","a_0",-8],["stat_change","poison","a_1","a_0",-8],["stat_change","fire","a_1","a_0",-8],["stat_change","attack","a_1","a_0",1],["stat_change","defence","a_1","a_0",1],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	
	"evade": ["evade","Evade","self","Heal and rotate the line.", [["creature_ani",true,"a_0","_selfbuff"],["stat_change","health","a_0","a_0",[3,4,5,6]],["creature_ani",false,"a_0","_idle"],["rotate_creatures","a"]]],
	"p_powder": ["p_powder","Purple Powder","self","Snort purple powder, dealing increasing damage to yourself but granting an attack boost.", [["creature_ani",true,"a_0","_selfbuff"],["stat_change","health","a_0","a_0",[-1]],["stat_change","attack","a_0","a_0",[6,7,8,10]],["creature_ani",false,"a_0","_idle"]]],
	
	"blind": ["blind","Blind","t_e_any","Lower the front creatures attack.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-16],["e_0",0]]],["creature_ani",true,"a_0","_allybuff"],["stat_change","attack","e_0","a_0",[-3,-4]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"confuse": ["confuse","Confuse","t_e_any","Lower the front creatures defence.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-16],["e_0",0]]],["creature_ani",true,"a_0","_allybuff"],["stat_change","defence","e_0","a_0",[-3,-4]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	
	#mark_for_death underworld_reach haunting
	
	"mark_for_death": ["mark_for_death","Mark for Death","t_e_any","They will soon perish.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-50],["e_0",0]]],["creature_ani",true,"a_0","_markdebuff"],["stat_change","defence","e_0","a_0",[-1,-2]],["stat_change","bleed","e_0","a_0",[8,10,12,14]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"underworld_reach": ["underworld_reach","Underworld Reach","t_e_any","Grab at all the living.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-5],["e_0",0]]],["creature_ani",true,"a_0","_attack1"],["stat_change","health","e_0","a_0",[-3,-4,-5]],["stat_change","health","e_1","a_0",[-3,-4,-5]],["stat_change","health","e_2","a_0",[-3,-4,-5]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"haunting": ["haunting","Haunting","t_e_any","Curse the enemies.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["e_0",-5],["e_0",0]]],["creature_ani",true,"a_0","_attack2"],["stat_change","bleed","e_0","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","poison","e_0","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","fire","e_0","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","bleed","e_1","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","poison","e_1","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","fire","e_1","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","bleed","e_2","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","poison","e_2","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["stat_change","fire","e_2","a_0",[1,1,1,1,1,2,3,4,5,6,7,8]],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	"worthy_sacrifice": ["worthy_sacrifice","Worthy Sacrifice","t_e_any","Kill a teammate to stat boost.", [["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["a_1",0],["a_1",0]]],["creature_ani",false,"a_0","_idle"],["stat_change","health","a_1","a_0",-1002],["stat_change","health","a_0","a_0",1002],["stat_change","attack","a_0","a_0",5],["stat_change","defence","a_0","a_0",5],["creature_ani",false,"a_0","_walk"],["creature_move",true,"a_0",[["ma_0",0],["ma_0",0]]],["creature_ani",false,"a_0","_idle"]]],
	
	"selfdestruct": ["selfdestruct","Self Destruct","self","you lose"],
	"spike": [],
	
	"dirt_slap": [],
	"shield": [],
	"stare": [],
	"siren_song": [],
	"dust_off": [],
	"taser": [],
	"energize": [],
	"fuel_up": [],
	"acid_rain": [],
	"pixie_dust": [],
	"heal_spores": [],
	"hypnotize": [],#have enemy do damage to their selfs
	
	"fire_breath": [],
	"focus": [],
	"bubbles": [],
	"clean": [],
}
