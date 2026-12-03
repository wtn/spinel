# A Hash's and an Array's predicates that have no block form, through a
# forwarder whose method_missing hands on its arguments and its block
# (`@o.__send__(m, *args, &block)`).
def t = (yield) rescue [$!.class, $!.message]
class Fwd
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
  def respond_to_missing?(m, p = false) = true
end
vals = [{ a: 1 }, [3, 1, 2]]
fs = vals.map { |v| Fwd.new(v) }
p t { fs[0].key?(:a) }, t { fs[0].has_key?(:b) }, t { fs[0].value?(1) }, t { fs[0].has_value?(2) }, t { fs[0].member?(:a) }
p t { fs[0].size }, t { fs[0].keys }
p t { fs[1].member?(3) }, t { fs[1].include?(1) }, t { fs[1].size }
