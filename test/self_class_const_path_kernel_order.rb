# self.class::X reaches Kernel only where Object has no X of its own and the class has Object for an ancestor
module Kernel
  KER = :kernel
  BOTH = :kernel
end
::BOTH = :top
module N
  class BasicObject; end
end
class Blank0 < BasicObject; end
class Blank < Blank0
  def class = ::Blank
  def q = self.class::KER
end
BA = BasicObject
class Aliased < BA
  def class = ::Aliased
  def q = self.class::KER
end
class Plain < BasicObject
  def class = ::Plain
  def q = self.class::KER
end
class K
  def q = self.class::BOTH
end
def t
  p yield
rescue NameError => e
  puts e.message
end
t { Blank.new.q }
t { Aliased.new.q }
t { Plain.new.q }
t { K.new.q }
module M
  class Object; end
  Object::XX = 3
  class K < Object
    def self.const_missing(n) = "miss #{n}"
    def q = self.class::XX
  end
end
t { M::K.new.q }
