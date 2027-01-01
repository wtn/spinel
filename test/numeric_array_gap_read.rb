# A write past the end of an Integer or Float Array leaves nil between, which
# a block parameter or a loop variable held as a plain number has no room for.
# Where the compiler does not follow the write to the Array, a use that CRuby
# refuses for nil, or that prints it, raises NotImplementedError; it read 0.
# CRuby prints nil or raises, so no_zero asks a child process that no 0 came
# out. A program for which 0 is as good as nil runs as in CRuby.
def hand(list) = yield(list)
def hand_floats(list) = yield(list)
def no_zero
  r, w = IO.pipe
  pid = fork do
    r.close
    $stdout.reopen(w)
    $stderr.reopen(File::NULL)
    yield
    $stdout.flush
    exit!(0)
  end
  w.close
  out = r.read
  Process.wait(pid)
  !out.include?("0")
end
def five(_x) = 5
def unless_gap(x, i) = i == 1 ? -1 : x

def ints
  a = [1]
  hand(a) { |q| q[2] = 2 }
  a
end
def floats
  a = [1.5]
  hand_floats(a) { |q| q[2] = 2.5 }
  a
end

a = ints
p no_zero { p a.map { |x| x } }, no_zero { p a.reject { |x| x.nil? } }, no_zero { p a.count { |x| x.nil? } }, no_zero { puts "#{a.map { |x| x }}" }
p no_zero { a.each { |x| p x } }, no_zero { for x in a do puts x.inspect end }, no_zero { a.each_with_index { |x, _i| p x } }
p no_zero { i = 0; while i < a.size; p a[i]; i += 1; end }, no_zero { i = 0; while i < a.size; v = a[i]; p v; i += 1; end }
p no_zero { a.inject(1) { |m, x| m * x }; p 0 }, no_zero { a.sum { |x| x }; p 0 }
p no_zero { a.map { |x| x * 2 }; p 0 }, no_zero { a.select { |x| x < 7 }; p 0 }, no_zero { s = 0; for x in a do s += x end; p 0 }
p no_zero { [7, 8, 9].then { |l| a.each { |x| l[x] } }; p 0 }, no_zero { a.each { |x| x.abs }; p 0 }, no_zero { i = 0; while i < a.size; 1 - a[i]; i += 1; end; p 0 }
f = floats
p no_zero { p f.map { |x| x } }, no_zero { f.select { |x| x < 9.5 }; p 0 }, no_zero { f.inject(1.5) { |m, x| m * x }; p 0 }
p no_zero { f.each { |x| p x } }, no_zero { s = 1.5; for x in f do s -= x end; p 0 }

# the gap's element is not read
n = 0
a.each { n += 1 }
a.each { |x| n += 1 }
a.each { |x| x }
p n, a.map { |x| 7 }, a.count { |x| true }, a.inject(0) { |m, x| m + 1 }
a.each_with_index { |x, i| p x if i != 1 }
a.each_with_index { |x, i| next if i == 1; p x }
a.each_with_index { |x, i| p unless_gap(x, i) }
p a.map { |x| five(x) }, a.each_with_index.map { |x, i| i == 1 ? -1 : x }
last = nil
a.each { |x| last = x }
p last
i = 0
while i < a.size
  v = a[i]
  i += 1
  next if i == 2
  p v
end
for x in a do n += 1 end
p n, x, a.group_by { |x| 1 }.size

# nil and 0 come to the same
p a.select { |x| x == 2 }, a.count { |x| x != 1 }, a.find_index { |x| x == 2 }
p a.map { |x| x.to_i }, a.sum { |x| x.to_i }
a.each { |x| p x if x == 2 }

# the gap is filled, or was never there
g = [1]
hand(g) { |q| q[2] = 2; q[1] = 9 }
p g.map { |x| x }, g.inject { |m, x| m + x }, g.select { |x| x > 1 }
for x in g do p x end
b = ints
b.delete_at(1)
b.each { |x| p x }
c = [4, 5]
p c.map { |x| x + 1 }, c.inject { |m, x| m * x }
d = ints
d.pop(2)
p d.map { |x| x * 3 }

# the gap comes about while the block runs
e = [1, 2, 3]
p no_zero { e.each { |x| p x; hand(e) { |q| q[5] = 6 } } }

# a block that takes the nil as it takes 0
a = [5]
hand(a) { |q| q[3] = 7 }
p a
p a.map { |x| x || 0 }, a.sum { |x| x || 0 }, a.inject(0) { |s, x| s + (x || 0) }, a.max_by { |x| x || 0 }
p a.map { |x| x.nil? ? 0 : x }, a.map { |x| x ? x : 0 }, a.map { |x| x == nil ? 0 : x }, a.map { |x| x.is_a?(Integer) ? x : 0 }
p a.select { |x| x && x > 0 }, a.filter_map { |x| x if x && x > 1 }, a.map { |x| x&.succ || 1 }, a.map { |x| x }.size
s = 0
a.each { |x| next if x.nil?; s += x }
a.each { |x| s += x if x }
for x in a; s += (x || 0); end
p s, a.map { |x| [x].size }, a.map { |x| "#{x}".size < 5 }, a.map { |x| x.hash; 1 }
p a.each_with_index { |x, i| x }.size
b = a.map { |x| x }
p b.size, b.sum { |x| x || 0 }
b = []
a.each { |x| b << x }
h = Hash.new(0)
a.each { |x| h[x] += 1 }
p b.size, b.sum { |x| x || 0 }, h.values.sum

# a rescue takes what CRuby raises
s = 0
begin
  a.each { |x| s += x }
rescue TypeError
  s = 1
end
a.sum { |x| x } rescue s = 2
puts "done"

# the block leaves, or asks, before the use
def stop = throw(:done)
catch(:done) do
  a.each { |x| stop if x.nil? || x == 0; p x }
end
i = 0
catch(:done) do
  a.each do |x|
    i += 1
    stop if i == 2
    p x
  end
end
p a.sum { |x| x.respond_to?(:abs) ? x.abs : 0 }
