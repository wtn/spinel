# `return` in the block of an each on a boxed receiver, in a program that
# makes a blockless collector's Enumerator: the return leaves the method
# with its value, on an Array, a Hash and the Enumerator.
def pair(w)
  w.each { |x| return [:early, x] if x == 2 }
  [:none]
end

def twice(w)
  w.each { |x| return x * 2 if x == 2 }
  0
end

def text(w)
  w.each { |x| return "s#{x}" if x == 2 }
  ""
end

def tail_pair(w)
  w.each { |x| return [:early, x] if x == 2 }
end

def nested(w)
  [10, 20].each do |k|
    w.each { |x| return [k, x] if x == 3 }
  end
  :none
end

def seen(w)
  n = 0
  w.each { |x| n += 1; return n if x == 3 }
  -1
end

def in_ensure(w)
  w.each { |x| return x if x == 1 }
  0
ensure
  puts "ensure"
end

[[1, 2, 3], [1, 2, 3].map, [1, 2, 3].select, [5, 6].map].each do |w|
  p pair(w), twice(w), text(w), nested(w), seen(w), in_ensure(w)
end
p tail_pair([1, 2, 3].map), tail_pair([1, 2, 3])
p pair([[2, 0]]), seen([3])

# the each of an Enumerator made in the method, over a boxed receiver
def hop_map(w)
  w.map.each { |x| return [:early, x] if x == 2 }
  :none
end

def hop_each(w)
  w.each.each { |x| return x * 2 if x == 2 }
  0
end

def hop_to_enum(w)
  w.to_enum.each { |x| return "s#{x}" if x == 2 }
  ""
end

def either(a, f)
  e = f ? a.map : a.select
  e.each { |x| return [x] if x == 2 }
  []
end

[[1, 2, 3], [5]].each { |w| p hop_map(w) }
[[1, 2, 3], [1, 2, 3].map, { a: 2 }].each { |w| p hop_each(w) }
[[1, 2, 3], [1, 2, 3].select].each { |w| p hop_to_enum(w) }
p either([1, 2, 3], true), either([1, 2, 3], false)
