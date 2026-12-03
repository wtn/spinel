# `super` in a method of a reopened Array, Hash or Range runs Enumerable's
# method of the name. An each of an included module, or of another class,
# comes after Array's own and leaves it as it is.
module Fives
  def each = (yield 5; self)
end
class Box
  def each = yield(1)
end
class Array
  include Fives
  def map(&b) = [:own_map, super(&b)]
  def select(&b) = [:own_select, super]
  def find(&b) = [:own_find, super(&b)]
  def sum = [:own_sum, super()]
  def first(*a) = a.empty? ? [:own_first, 1] : [:own_first_n, a[0]]
  def take(n) = [:own_take, super(n)]
  def count = [:own_count, super]
  def any?(&b) = [:own_any, super(&b)]
  def sort_by(&b) = [:own_sort_by, super(&b)]
  def uniq = [:own_uniq, super()]
  def to_a = [:own_to_a, super()]
  def each_slice(n, &b) = (puts "own each_slice"; super(n, &b))
  def zip(o) = [:own_zip, super(o)]
end

xs = [3, 1, 2]
p xs.map { |x| x * 2 }
p xs.select { |x| x > 1 }
p xs.find { |x| x < 3 }
p xs.sum
p xs.take(2)
p xs.count
p xs.any? { |x| x > 2 }
p xs.sort_by { |x| -x }
p [1, 1, 2].uniq
p xs.to_a
xs.each_slice(2) { |s| p s }
p xs.zip([7, 8, 9])

class Hash
  def map(&b) = [:own_map, super(&b)]
  def find(&b) = [:own_find, super]
  def count = [:own_count, super()]
  def all?(&b) = [:own_all, super(&b)]
  def to_a = [:own_to_a, super()]
  def take(n) = [:own_take, super(n)]
  def sort_by(&b) = [:own_sort_by, super(&b)]
  def reduce(init, &b) = [:own_reduce, super]
end

h = { b: 2, a: 1 }
p h.map { |k, v| [k, v * 2] }
p h.find { |k, v| v > 1 }
p h.count
p h.all? { |k, v| v > 0 }
p h.to_a
p h.take(1)
p h.sort_by { |k, v| v }
p h.reduce(0) { |s, kv| s + kv[1] }

class Range
  def map(&b) = [:own_map, super(&b)]
  def select(&b) = [:own_select, super]
  def sum = [:own_sum, super()]
  def count = [:own_count, super]
  def inject(&b) = [:own_inject, super(&b)]
  def sort_by(&b) = [:own_sort_by, super(&b)]
  def each_with_index(&b) = (puts "own each_with_index"; super(&b))
  def zip(o) = [:own_zip, super(o)]
end

r = (1..4)
p r.map { |x| x * 2 }
p r.select { |x| x > 2 }
p r.sum
p r.count
p r.inject { |s, x| s + x }
p r.sort_by { |x| -x }
r.each_with_index { |x, i| p [x, i] }
p r.zip([7, 8, 9, 10])
p Box.new.each { |x| x + 1 }
