# A store into an Integer Array held in another Array's slot puts the Array
# it becomes back in the slot, for a multiple assignment's index target and
# for a single store whose key is a call. The receiver `x[0]` and the key
# are evaluated once.
def k(t) = (puts "key #{t}"; t)
def val(t) = (puts "val #{t}"; t)
r1 = [[1, 2], 3]
x1 = [r1, 1][0]
x1[0][1], b = "s", 2
p r1
r2 = [[1, 2], 3]
x2 = [r2, 1][0]
x2[0][1], x2[0][0] = "u", :v
p r2
r3 = [[1, 2], 3]
x3 = [r3, 1][0]
x3[0][k(1)] = val("t")
p r3
AA = [[0, 0], [0, 0]]
def aa(t) = (puts "aa #{t}"; AA)
aa("x")[k(0)][k(1)] = val(5)
p AA
