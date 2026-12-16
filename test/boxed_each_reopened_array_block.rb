# A boxed Array whose reopening defines each or each_with_index
# runs the definition for a call with a block.
class Array
  def each(*a) = a.size
  def each_with_index = :ewi
end

x = [[1], 5][ARGV.size]
p x.each { |v| v }
p x.each(1) { |v| v }
p x.each_with_index { |v, i| v }

class Hash
  def each = :heach
end
h = [{a: 1}, 5][ARGV.size]
p h.each { |k, v| k }
p [[2], 5][ARGV.size].each { |v| v }
