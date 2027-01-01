# The methods of Enumerable on a Range: over a program's each, and over the walk of a Range with other ends.
class Step
  include Comparable
  attr_reader :at
  def initialize(at) = @at = at
  def succ = Step.new(@at + 1)
  def <=>(other) = @at <=> other.at
  def inspect = "s#{@at}"
end

def try(name)
  puts "#{name}: #{yield.inspect}"
rescue StandardError => e
  puts "#{name}: #{e.class}: #{e.message}"
end

steps = (Step.new(1)..)
try("any?") { steps.any? { |s| s.at > 2 } }
try("find") { steps.find { |s| s.at > 2 } }
try("none?") { steps.none? }
try("first") { steps.first(2) }
try("lazy") { steps.lazy.map { |s| s.at * 2 }.first(2) }
try("each_slice") { steps.each_slice(2) { |s| break s } }
try("each_entry") { steps.each_entry.next }
try("max") { steps.max(2) }
try("min") { steps.min { 0 } }
try("count") { steps.count }
try("to_a") { steps.to_a }
try("min") { steps.min(2) }
try("each_entry") { (1..3).each_entry { |v| v } }
try("each_entry") { (1..3).each_entry.to_a }
try("each_entry(1)") { (1..3).each_entry(1) { |v| v } }
try("compact") { (1..3).compact }
try("symbols") { (:a..:c).each_cons(2).to_a }
try("drop") { ("a".."c").drop(1) }
try("last") { (1..).last }
try("size") { (..3).size }
try("first") { (..3).first(2) }
try("min") { (..3).min(2) }
try("reverse_each") { (1..).reverse_each { |v| v } }

class Range
  def each
    return to_enum(:each) unless block_given?
    yield 5
    yield 7
    self
  end
end

[1..3, "a".."c", Step.new(1)..Step.new(3), 1.., 1.0..2.0, 2**70..2**70 + 1].each do |r|
  puts r.inspect
  try("map") { r.map { |v| v + 1 } }
  try("map") { r.map }
  try("find") { r.find { |v| v > 5 } }
  try("first") { r.first(1) }
  try("tally") { r.tally }
  try("sort_by") { r.sort_by { |v| -v } }
  try("each_slice") { r.each_slice(1).to_a }
  try("inject") { r.inject(:+) }
  try("sum") { r.sum { |v| v * 2 } }
  try("min") { r.min(1) }
  try("zip") { r.zip([1, 2]) }
  try("each_with_index") { r.each_with_index.to_a }
  try("each_entry") { r.each_entry.to_a }
  try("grep") { r.grep(6..) }
  try("lazy") { r.lazy.map { |v| [v] }.to_a }
  try("sort") { r.sort { |a, b| b <=> a } }
end
r = 1..3
p r.to_a, [*r], Array(r), r.last(2), r.max(2), r.count, r.sum, r.size, r.minmax, r.include?(7), r.reverse_each.to_a
p ("a".."c").count, ("a".."c").to_a
p (..3).max(2), (...3).last(2), ("a".."c").max(2), (3..1).max(2)
p (1..3.5).count, (1.0..3).count
try("take") { r.take(1, 2) }
try("min") { r.min(1, 2) }
try("any?") { r.any?(1, 2) }
class Range
  def each
    yield 5, 1
    yield 7, 2
    self
  end
end
p r.first(2), r.min(2), r.take(2), r.to_h
try("reverse_each") { ("a".."c").reverse_each(1, 2) }
p Enumerable.instance_method(:first).bind_call(r, 2)
