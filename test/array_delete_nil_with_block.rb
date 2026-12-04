# spinel: int64
# Array#delete with a block runs the block on a miss alone: deleting a nil
# element answers nil, though the block's value would stand in for a miss
i = [5, nil][1]
b = [1, nil, 3]
p b.delete(i) { :missing }
p b
p b.delete(i) { :missing }

j = [2**70, nil][1]
c = [1, nil, 3]
p c.delete(j) { :missing }
p c

s = ["a", nil, "b"]
p s.delete(nil) { |x| [:missing, x] }
p s.delete(nil) { |x| [:missing, x] }
p [nil, nil, 1].delete(nil) { :missing }

# an Integer or Float Array whose gap a write past the end filled with nil
k = ARGV.size + 3
a = [1, 2]
a[k] = 5
p a.delete(nil) { :missing }
p a
p a.delete(nil) { :missing }
p a.delete(2) { :missing }
p a.delete(9) { |x| x * 2 }
f = [1.5]
f[k] = 2.5
p f.delete(i) { :missing }
p f

# a receiver of more than one kind
x = [[1, nil, 3], {a: 1}][ARGV.size]
p x.delete(nil) { :missing }
def del(a, v) = a.delete(v) { :missing }
p del([1, nil], nil)
p del(["a", nil], nil)
p del([1, 2], nil)
