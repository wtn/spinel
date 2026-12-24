# const_get(name, false) with a name only the run gives searches the receiver's
# own constants, for a String, a Symbol or an object with to_str.
class Name
  def initialize(v) = @v = v
  def to_str = @v
end
module M
  X = 1
end
class P
  Y = 2
  class Inner; end
end
class Q < P
  Z = 3
  include M
end
TOP = 4
def w
  p yield
rescue NameError => e
  puts "#{e.class}: #{e.message}"
end
[P, Q, M, Object].each do |k|
  ["X", "Y", "Z", "TOP", "Inner"].each do |n|
    next if k == Object && n != "TOP"
    w { k.const_get(n, false) }
    w { k.const_get(n.to_sym, k.nil?) }
  end
  w { k.const_get(Name.new(k == Object ? "TOP" : "Y"), false) }
  w { k.const_get(Name.new(k == Object ? "TOP" : "Y"), true) }
end
["X", "Y", "Z"].each do |n|
  w { Q.const_get(n, false) }
  w { Q.const_get(Name.new(n), false) }
  w { Q.const_get(n, n == "Y") }
end

# a builtin receiver is named in the miss
[:X, :Z].each do |n|
  w { String.const_get(n, false) }
  w { Comparable.const_get(Name.new(n.to_s), false) }
  w { M.const_get(n, nil) }
end
