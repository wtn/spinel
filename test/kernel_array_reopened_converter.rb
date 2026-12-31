# Kernel#Array asks a value of a builtin class for the to_ary or to_a the
# program defines on the class, private or not, then wraps it
class Integer
  def to_ary = self < 0 ? :no : (self.zero? ? nil : [self, "int"])

  private

  def to_a = [:private_to_a]
end
class String
  def to_a = chars
end
class Symbol
  def to_ary = [self, "sym"]
end
class NilClass
  def to_a = [:nil_to_a]
end
class Hash
  def to_ary = [:hash_to_ary]
end
class Float
  def to_a = [to_i]
end
class Own
  def to_ary = [:own]
end

p Array(5), Array(0), Array("ab"), Array(:s), Array(nil), Array({ a: 1 })
p Array(2.5), Array(true), Array([1]), Array(1..2), Array(Own.new)
mixed = [7, "cd", :t, nil, {}, 3.5, [2], false]
mixed.each { |v| p Array(v) }
p Kernel.Array(5)
begin
  Array(-1)
rescue TypeError => e
  puts e.message
end
