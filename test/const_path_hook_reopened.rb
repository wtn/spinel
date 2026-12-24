# const_missing takes a `self::` miss of a name a later reopening writes, of a
# reopened builtin's, and of a private constant
class K
  def self.const_missing(n) = "missing #{n}"
  def x = self.class::X
end
p K.new.x
class K; X = 3; end
p K.new.x, K::X

class Float
  def self.const_missing(n) = "float #{n}"
  def z = self.class::Zed
end
p 1.5.z

class Held
  def self.const_missing(n) = "held #{n}"
  Sec = 1
  private_constant :Sec
  def s = self.class::Sec
  def self.t = self::Sec
end
p Held.new.s, Held.t

class Passed
  X = 3
  private_constant :X
  def self.const_missing(n) = super
  def x = self.class::X
end
begin
  Passed.new.x
rescue NameError => e
  puts e.message
end
class Float
  def inf = self.class::INFINITY
end
p 1.5.inf
class Sup
  def self.const_missing(n) = super
end
class Kept < Sup
  def q = self.class::Held
end
class Kept
  Held = 3
  private_constant :Held
end
begin
  p Kept.new.q
rescue NameError => e
  p e.message
end
