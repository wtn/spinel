# a write by `::` or `Object::` is not reached through a class, a Kernel constant is
module Kernel; KER = :ker; end
::X = 4
Object::Y = 5
class K
  def self.const_missing(n) = "missing #{n}"
  def x = self.class::X
  def y = self.class::Y
  def ker = self.class::KER
end
p K.new.x, K.new.y, K.new.ker, X, Y
class J
  KER = 1
  def ker = self.class::KER
end
class L < J; end
class M
  def ker = self.class::KER
end
class N < M; KER = 2; end
p J.new.ker, L.new.ker, M.new.ker, N.new.ker
# a Kernel constant not written yet is the class's own miss
class R
  def self.const_missing(n) = "m #{n}"
  def q = self.class::LATE
end
class T
  def q = self.class::LATE
end
p R.new.q
begin; p T.new.q; rescue NameError => e; puts e.message; end
module Kernel; LATE = :late; end
p R.new.q, T.new.q
