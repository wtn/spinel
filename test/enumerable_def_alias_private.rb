module Enumerable
  def ex; end
  alias eh ex
  private :eh
  alias shown ex
end

p Array.private_method_defined?(:eh)
p Array.method_defined?(:eh)
p Array.public_method_defined?(:eh)
p Array.method_defined?(:shown)
p Hash.private_method_defined?(:eh)
p Hash.method_defined?(:eh)
p Range.private_method_defined?(:eh)
p Range.method_defined?(:shown)
p Enumerator.private_method_defined?(:eh)
p Struct.private_method_defined?(:eh)
p Set.private_method_defined?(:eh)
p Set.method_defined?(:eh)
p Array.private_method_defined?(:ex)
p Array.method_defined?(:ex)
class Walker
  include Enumerable
  def each; yield 1; end
end
p Walker.private_method_defined?(:eh)
p Walker.method_defined?(:eh)
p Walker.method_defined?(:shown)
