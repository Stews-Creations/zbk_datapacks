execute store result score #queued de_fm run data get storage zbk_der_eisendrache:map_mask queue
execute store result score #pending de_fm run data get storage zbk_der_eisendrache:map_mask pending
tellraw @s [{text:"Mask: saved ",color:"gold"},{score:{name:"#count",objective:"de_fm"}},{text:" | queued "},{score:{name:"#queued",objective:"de_fm"}},{text:" | waiting for chunks "},{score:{name:"#pending",objective:"de_fm"}},{text:" | running (1=yes) "},{score:{name:"#running",objective:"de_fm"}},{text:" | limit reached (1=yes) "},{score:{name:"#limit",objective:"de_fm"}}]
