module Enumerable
  def sum = [:prog, to_a.size]

  def addn(n) = [n, to_a]

  def addm(a, b) = [a, b, to_a]

  def opt(a, b = 2) = [a, b, to_a]
end

p (1..3).method(:sum).call
p [1, 2].method(:sum).call
p({a: 1}.method(:sum).call)
x = ARGV.empty? ? (1..3) : [9]
p x.method(:sum).call
p (1..3).sum

p [1, 2].method(:addn).curry[5]
p (1..2).method(:addn).curry[5]
p({a: 1}.method(:addn).curry[5])
p [1, 2].method(:addm).curry[5][6]
p [1, 2].method(:opt).curry[5]
p [1, 2].method(:opt).curry(2)[5][6]
p [1, 2].method(:addn).to_proc.call(5)

module Enumerable
  def first(*) = :pfirst

  def min(*) = :pmin
end

p (1..3).method(:first).call
p (1..3).method(:min).call
p (1..3).method(:first).call(2)
p [4, 5].method(:first).call
