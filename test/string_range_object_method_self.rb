# A method the program defines in Object, in Kernel or in a module Object
# includes runs with a Range of Strings as self, as it does for an Integer
# or a Float Range: through the member Array, `self.class` was Array. A
# method of Range's own or Enumerable's of the same name (map) and an
# Array receiver call what they did.
module Tagged
  def mtag = [:mod, self.class]
end
class Object
  include Tagged
  def tag = [:obj, self.class]
  def ends = [first, last]
  def wrap(a, &b) = [a, b ? b.call(self) : nil]
  def count_up = map(&:upcase)
  def map = :objmap
end
module Kernel
  def ktag = [:kernel, self.class]
end
class Array
  def tag = [:arr]
end
r = ("a".."c")
p r.tag, r.ends, r.wrap(1) { |x| x.to_a.size }, r.count_up, r.ktag, r.mtag
p ("a".."c").tag
p r.map(&:upcase)
p ("a"..).tag
p [1].tag, (1..2).tag, (1.0..2.0).tag
