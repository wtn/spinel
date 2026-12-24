# An empty container ahead of a nil, `c ? [] : nil` or a `case` with such
# arms, leaves the nil one: a use of it is nil's, never an empty Array's.
def tern(c) = c ? [] : nil
def modif(c) = ([] if c)
def built(c) = c ? Array.new : nil
def parens(c) = c ? ([]) : nil
def two_ways(c) = c ? (c ? [] : nil) : nil
def chain(c)
  if c then [] elsif c.nil? then nil end
end

def by_when(c)
  case c
  when true then []
  end
end

def nil_first(c)
  case c
  when false then nil
  when true then Array.new
  end
end

def by_in(c)
  case c
  in false then nil
  else []
  end
end

def early(c)
  return [] if c
  nil
end

def late(c)
  return nil unless c
  []
end

def table(c)
  c ? {} : nil
end

def seen(x)
  p x == [], x.nil?, x
rescue NoMethodError => e
  p e.message
end

[false, true].each do |c|
  seen tern(c)
  seen modif(c)
  seen built(c)
  seen parens(c)
  seen two_ways(c)
  seen chain(c)
  seen by_when(c)
  seen nil_first(c)
  seen by_in(c)
  seen early(c)
  seen late(c)
  seen table(c)
end

def uses(x)
  x.each_with_index.to_a
rescue NoMethodError => e
  e.message
end

def meet(x)
  x & [1]
rescue NoMethodError => e
  e.message
end

p uses(tern(false)), uses(by_when(false)), uses(tern(true))
p meet(tern(false)), meet(by_when(false)), meet(tern(true))
p tern(false) | [1], by_when(true) | [1]
puts tern(false)
puts by_when(false)

# The literal stays a container that takes elements.
a = tern(true)
a << 1 << "two"
h = table(true)
h[:k] = 2
p a, h
b = by_when(true)
b.push(3)
p b.size, b
