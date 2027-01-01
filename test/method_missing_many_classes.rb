# more classes with a method_missing than a fixed list had room for: the instance side, super and a computed send (16),
# and the class side (8)
class Plain
  def go = :go
  def self.go = :cgo
end
class Base
  def bare = gone(1)
  def up(a) = super
  def self.up(a) = super
end
class M0 < Base
  def method_missing(name, *args) = [0, name, args]
  def self.method_missing(name, *args) = [:c0, name, args]
end
class M1 < Base
  def method_missing(name, *args) = [1, name, args]
  def self.method_missing(name, *args) = [:c1, name, args]
end
class M2 < Base
  def method_missing(name, *args) = [2, name, args]
  def self.method_missing(name, *args) = [:c2, name, args]
end
class M3 < Base
  def method_missing(name, *args) = [3, name, args]
  def self.method_missing(name, *args) = [:c3, name, args]
end
class M4 < Base
  def method_missing(name, *args) = [4, name, args]
  def self.method_missing(name, *args) = [:c4, name, args]
end
class M5 < Base
  def method_missing(name, *args) = [5, name, args]
  def self.method_missing(name, *args) = [:c5, name, args]
end
class M6 < Base
  def method_missing(name, *args) = [6, name, args]
  def self.method_missing(name, *args) = [:c6, name, args]
end
class M7 < Base
  def method_missing(name, *args) = [7, name, args]
  def self.method_missing(name, *args) = [:c7, name, args]
end
class M8 < Base
  def method_missing(name, *args) = [8, name, args]
  def self.method_missing(name, *args) = [:c8, name, args]
end
class M9 < Base
  def method_missing(name, *args) = [9, name, args]
  def self.method_missing(name, *args) = [:c9, name, args]
end
class M10 < Base
  def method_missing(name, *args) = [10, name, args]
  def self.method_missing(name, *args) = [:c10, name, args]
end
class M11 < Base
  def method_missing(name, *args) = [11, name, args]
  def self.method_missing(name, *args) = [:c11, name, args]
end
class M12 < Base
  def method_missing(name, *args) = [12, name, args]
  def self.method_missing(name, *args) = [:c12, name, args]
end
class M13 < Base
  def method_missing(name, *args) = [13, name, args]
  def self.method_missing(name, *args) = [:c13, name, args]
end
class M14 < Base
  def method_missing(name, *args) = [14, name, args]
  def self.method_missing(name, *args) = [:c14, name, args]
end
class M15 < Base
  def method_missing(name, *args) = [15, name, args]
  def self.method_missing(name, *args) = [:c15, name, args]
end
class M16 < Base
  def method_missing(name, *args) = [16, name, args]
  def self.method_missing(name, *args) = [:c16, name, args]
end
class Object
  def from_root = nowhere(2)
end
def show = (p yield)
def try
  yield
rescue NoMethodError => e
  e.message.sub(/0x\h+/, "")
end
objects = [M0.new, M1.new, M2.new, M3.new, M4.new, M5.new, M6.new, M7.new, M8.new, M9.new, M10.new, M11.new, M12.new, M13.new, M14.new, M15.new, M16.new]
classes = [M0, M1, M2, M3, M4, M5, M6, M7, M8, M9, M10, M11, M12, M13, M14, M15, M16]
name = [:gone, :go][ARGV.size]
[Plain.new, *objects].each do |x|
  show { [try { x.gone(1) }, try { x.go }, try { x&.gone }, try { x.__send__(name, 1) }, try { x.public_send(name) }, try { x.from_root }] }
end
[Base.new, *objects].each { |x| show { [try { x.bare }, try { x.up(1) }] } }
[Plain, *classes].each { |k| show { [try { k.go }, try { k.gone(1) }] } }
[Base, *classes].each { |k| show { try { k.up(1) } } }

# an object's own method is no miss, and a hook that is made later is asked once it is there
own = objects.map { |x| x.dup }
first = M0.new
def first.gone(*) = :own
[first, *own].each { |x| show { x.gone } }
class L0; end
class L1; end
class L2; end
class L3; end
class L4; end
class L5; end
class L6; end
class L7; end
class L8; end
class L9; end
class L10; end
class L11; end
class L12; end
class L13; end
class L14; end
class L15; end
class L16; end
late = [L0.new, L1.new, L2.new, L3.new, L4.new, L5.new, L6.new, L7.new, L8.new, L9.new, L10.new, L11.new, L12.new, L13.new, L14.new, L15.new, L16.new]
2.times do |t|
  show { late.map { |x| try { x.gone } } }
  L0.class_eval { def method_missing(name, *) = [:late, 0, name] } if t == 0
  L1.class_eval { def method_missing(name, *) = [:late, 1, name] } if t == 0
  L2.class_eval { def method_missing(name, *) = [:late, 2, name] } if t == 0
  L3.class_eval { def method_missing(name, *) = [:late, 3, name] } if t == 0
  L4.class_eval { def method_missing(name, *) = [:late, 4, name] } if t == 0
  L5.class_eval { def method_missing(name, *) = [:late, 5, name] } if t == 0
  L6.class_eval { def method_missing(name, *) = [:late, 6, name] } if t == 0
  L7.class_eval { def method_missing(name, *) = [:late, 7, name] } if t == 0
  L8.class_eval { def method_missing(name, *) = [:late, 8, name] } if t == 0
  L9.class_eval { def method_missing(name, *) = [:late, 9, name] } if t == 0
  L10.class_eval { def method_missing(name, *) = [:late, 10, name] } if t == 0
  L11.class_eval { def method_missing(name, *) = [:late, 11, name] } if t == 0
  L12.class_eval { def method_missing(name, *) = [:late, 12, name] } if t == 0
  L13.class_eval { def method_missing(name, *) = [:late, 13, name] } if t == 0
  L14.class_eval { def method_missing(name, *) = [:late, 14, name] } if t == 0
  L15.class_eval { def method_missing(name, *) = [:late, 15, name] } if t == 0
  L16.class_eval { def method_missing(name, *) = [:late, 16, name] } if t == 0
end
