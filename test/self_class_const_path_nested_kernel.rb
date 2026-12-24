# only the top-level Kernel is reached through self.class::X; a module of the name nested elsewhere is not
module N
  module Kernel
    X = :nested
  end
  class BasicObject; end
  class K < BasicObject
    def q = self.class::Y
  end
end
module Kernel
  Y = :top
end
class J
  def q = self.class::X
end
begin
  p J.new.q
rescue NameError => e
  puts e.message
end
p N::K.new.q
