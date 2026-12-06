class C
  def !~(x) = :own
end
class Other
  def =~(x) = 7
end
module Namespace
  class C
  end
  def self.check(value) = value !~ /a/
end
[::C.new, Other.new].each { |v| p Namespace.check(v) }
