# infinity
execute if predicate qq:is_infinity_arrow on origin if items entity @s weapon.mainhand minecraft:crossbow[minecraft:enchantments~[{enchantments:"qq:rapid_fire"}]] if function qq:utility/projectile/has_arrow run return run item modify entity @s weapon.mainhand qq:charge
execute if predicate qq:is_infinity_arrow on origin if items entity @s weapon.offhand minecraft:crossbow[minecraft:enchantments~[{enchantments:"qq:rapid_fire"}]] if function qq:utility/projectile/has_arrow run return run item modify entity @s weapon.offhand qq:charge

# no infinity
execute on origin if items entity @s weapon.mainhand minecraft:crossbow[minecraft:enchantments~[{enchantments:"qq:rapid_fire"}]] if function qq:utility/projectile/take_arrow run return run item modify entity @s weapon.mainhand qq:charge
execute on origin if items entity @s weapon.offhand minecraft:crossbow[minecraft:enchantments~[{enchantments:"qq:rapid_fire"}]] if function qq:utility/projectile/take_arrow run return run item modify entity @s weapon.offhand qq:charge