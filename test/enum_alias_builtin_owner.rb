# Builtin receiver methods (and alias chains on reopened builtins) take
# precedence over a bare alias in reopened Enumerable, and respond_to? probes
# for the aliased name match CRuby.

class Array
  def own_val = :arr
  alias mid_val own_val
  alias chain_val mid_val
  alias len2 length
end

module Enumerable
  alias chain_val select
  alias len2 count
  alias size count
  alias length count
  alias sum count
  alias min count
  alias select2 select
end

def read_size(x) = x.size

a = [1, 2, 3]
h = { a: 1, b: 2 }
r = 1..4
e = [10, 20].each

p [1].chain_val
p [1, 2].len2
p [1].size
p a.size
p read_size(a)
p a.length
p a.sum
p({ a: 1 }.size)
p h.size
p read_size(h)
p((1..3).size)
p r.size
p read_size(r)
p r.min
p e.size
p [1].respond_to?(:select2)
p a.respond_to?(:select2)
