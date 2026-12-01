# A multiple assignment whose earlier target rebinds a receiver variable
# keeps the new binding, and a Range key's store goes to the receiver read
# first, an Array or a String, held in a variable or in a slot.
old = [1, 2, 3]
rv = [old, :x][0]
rv, rv[0..1] = [9], [7]
p [rv, old]
st = "abc".dup
rv = [st, :x][0]
rv, rv[0..1] = "zz", "Q"
p [rv, st]
# a String in a slot that an earlier target replaces
sv = "abc".dup
x = [[sv, :y], 0][0]
x[0], x[0][0..1] = "zz", "Q"
p [x, sv]
