# a conditional def under `defined?(Other.name)`, copied by module_function: both the module function and the private instance copy
module Other; end
module SU
  if defined?(Other.fixed_compare)
    def fixed_compare(a, b) = :native
  else
    def fixed_compare(a, b)
      raise ArgumentError, "length mismatch" unless a.bytesize == b.bytesize
      a == b
    end
  end
  module_function :fixed_compare

  def secure(a, b) = a.bytesize == b.bytesize && fixed_compare(a, b)
  module_function :secure
end

class Rot
  include SU
  def t(a, b) = secure(a, b)
  def u(a, b) = fixed_compare(a, b)
end

p SU.secure("abc", "abc"), SU.secure("abc", "abd"), SU.secure("ab", "abc")
p SU.fixed_compare("abc", "abc")
begin
  SU.fixed_compare("a", "bc")
rescue ArgumentError => e
  p e.message
end
p Rot.new.t("x", "x"), Rot.new.u("x", "y")
p Rot.new.respond_to?(:fixed_compare), Rot.new.respond_to?(:fixed_compare, true), SU.respond_to?(:fixed_compare)

module Native; def self.cmp(a, b) = a == b; end
module SV
  if defined?(Native.cmp)
    def cmp(a, b) = Native.cmp(a, b)
  else
    def cmp(a, b) = :fallback
  end
  module_function :cmp
  def both(a, b) = cmp(a, b)
  module_function :both
end
p SV.both("a", "a"), SV.cmp("a", "b")
