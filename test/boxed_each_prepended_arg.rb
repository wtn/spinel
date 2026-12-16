# An each a module prepended to Array defines, or that Array's reopening
# defines, answers a call through a boxed receiver, with or without an
# argument and a block.
module M
  def each(*a) = a.size
end
Array.prepend M

x = [[1], 5][ARGV.size]
p x.each(1)
p x.each
p x.each { |v| v }
p x.each(1) { |v| v }
p x.each(1, 2) { }
p [1].each { |v| v }
p [1].each(1)
