# `super` past an `undef` raises in initialize_dup, initialize_clone and a
# send which only passes its parameters on.
class E1; undef send; end
class E2 < E1
  def send(*a, &b) = super
end
begin; E2.new.send(:to_s); rescue NoMethodError => e; p e.name, e.class; end
class F1; undef __send__; end
class F2 < F1
  def __send__(n) = super
end
begin; F2.new.__send__(:to_s); rescue NoMethodError => e; p e.name; end
class H1; undef public_send; end
class H2 < H1
  def public_send(...) = super
end
begin; H2.new.public_send(:to_s); rescue NoMethodError => e; p e.class; end
p 1.send(:+, 2), [3].send(:size)
class J1; undef initialize_dup; end
class J2 < J1
  def initialize_dup(o) = (puts "d"; begin; super; rescue NoMethodError => e; p e.name, e.class; end)
end
J2.new.dup
class K1; undef initialize_clone; end
class K2 < K1
  def initialize_clone(o) = (puts "c"; super)
end
begin; K2.new.clone; rescue NoMethodError => e; p e.message; end
class L1; end
class L2 < L1
  def initialize_dup(o) = (puts "g"; super)
  def initialize_clone(o) = (puts "h"; super)
end
L2.new.dup; L2.new.clone
class M1; undef initialize_dup; end
class M2 < M1
  def initialize_copy(o) = puts("copy")
  def initialize_dup(o)
    super
  rescue NoMethodError
    puts "nm"
  end
end
M2.new.dup
class I2
  def initialize_dup(o) = (puts "i"; super)
end
I2.new.dup
class I1; undef initialize_dup; end
I2.new.dup
