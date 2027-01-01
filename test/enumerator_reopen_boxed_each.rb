# A boxed Enumerator runs the each of the program's Enumerator with a block
# too, and the methods of a module Enumerator includes, which stands ahead of
# Enumerable and Kernel and behind Enumerator's own. An arithmetic sequence
# keeps the methods of its own class.
module Extra
  def eql?(other) = :extra
  def first(*args) = [:extra, args]
  def size = :extra
end

class Enumerator
  include Extra
  def each(*args) = block_given? ? [:each, yield(5)] : self
  def step(*args) = [:step, args]
end

x = [1.step(7, 3), [1, 2].each, (1..9) % 4, [6, 7], (1..2)]
p x[1].each { |v| v * 2 }, x[1].each.class
x[1].each { |v| p v }
p x[0].each { |v| p v }, x[2].each { |v| p v }
p x[3].each { |v| p v }, x[4].each { |v| p v }
p x.first(3).map { |e| e.each { |v| v } }
p [1, 2].each.each { |v| v }, 1.step(7, 3).each { |v| p v }

p x[1].eql?(1), x[1].first, x[1].first(1), x[1].size
p x[0].eql?(1), x[0].first, x[0].first(1), x[0].size
p [1, 2].each.size, [1, 2].each.first, 1.step(7, 3).size
p 1.step(7, 3).first(2), [[1].each].map(&:size)
p [1, 2].each.step(by: 2), x[1].step(2)

# with_index, each_with_index and each_with_object are Enumerator's own, which call no each of the program's
p x[1].with_index(1) { |v, i| break [v, i] }, x[1].each_with_index { |v, i| p [v, i] }.class
p x[1].each_with_object(:m) { |v, m| break [v, m] }, x[1].each_slice(2) { |v| break v }
