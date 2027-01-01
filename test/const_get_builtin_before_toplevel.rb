# const_get on a builtin reads the builtin's own constant ahead of a top-level one of the same name.
PI = :top
MAX = :top
LOCK_EX = :top
WNOHANG = :top
IGNORECASE = :top
OTHER = :other

class Stat; end
class Status; end

p Math.const_get(:PI) > 3, Math.const_get("PI").round(2)
p Float.const_get(:MAX) == Float::MAX
p File.const_get(:LOCK_EX), IO.const_get(:LOCK_EX)
p Process.const_get(:WNOHANG) == Process::WNOHANG
p Regexp.const_get(:IGNORECASE)
p File.const_get(:Stat), Process.const_get(:Status)

# a name the builtin lacks goes on to the top level
p Integer.const_get(:MAX), File.const_get(:OTHER), Object.const_get(:PI)

def read(mod, name) = mod.const_get(name)
p read(Math, :PI).round(2), read(Object, :PI), read(File, :Stat), read(String, :Stat)
p PI, MAX, Stat
