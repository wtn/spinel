# A Kernel#=== or Object#=== of the program's runs where the object's class has
# none, and may answer a String.
class T < Time; end
class C; end
module Kernel; def ===(o) = "k"; end
a = T.at(1)
p a === a, a === 2
x = [a, 1][ARGV.size]
p x === a
c = C.new
p c === c, c === 2
