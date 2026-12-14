# Block calls of Enumerable's methods on self, in methods the program adds
# to Enumerable, where the object has no each: a class that includes
# Enumerable, and an object that extends it. Each raises NoMethodError for
# each, and the block does not run.
module Enumerable
  def twice = map { |x| note(x) * 2 }
  def odd_out = reject { |x| note(x).odd? }
  def blanks? = none? { |x| note(x) }
  def walk
    each { |x| note(x) }
  end
  def idx(k) = each_with_object({}) { |x, h| h[note(x)] = k }
  def listed = each_with_object([]) { |x, a| a << note(x) }
  def grp = group_by { |x| note(x) }
  def tot = inject(0) { |a, x| a + note(x) }
  def note(x)
    puts "block ran"
    x
  end
end

class Bare
  include Enumerable
end

class Plain; end

def try(name)
  yield
  puts "#{name}: no error"
rescue NoMethodError => e
  puts "#{name}: #{e.class} #{e.name}"
end

o = Bare.new
try(:twice) { o.twice }
try(:odd_out) { o.odd_out }
try(:blanks?) { o.blanks? }
try(:walk) { o.walk }
try(:idx) { o.idx(1) }
try(:listed) { o.listed }
try(:grp) { o.grp }
try(:tot) { o.tot }

x = Plain.new
x.extend(Enumerable)
p x.is_a?(Enumerable), Plain.new.is_a?(Enumerable)
try(:twice) { x.twice }
try(:odd_out) { x.odd_out }
try(:blanks?) { x.blanks? }
try(:walk) { x.walk }
try(:idx) { x.idx(1) }
try(:listed) { x.listed }
try(:grp) { x.grp }
try(:tot) { x.tot }
