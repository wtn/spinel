# const_get of a builtin's constant where a module that the program mixes into Object or into File has constants of the names
module Shadow
  DIG = :shadow
  PI = :shadow
  SYNC = :shadow
end
class File
  include Shadow
end
include Shadow
p Float.const_get(:DIG), Math.const_get(:PI), Object.const_get("Math::PI"), File.const_get(:SYNC)
