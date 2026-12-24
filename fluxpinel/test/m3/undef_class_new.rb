# undef_method :new in Class leaves the classes that have a singleton method new of their own
require "set"
Pair = Struct.new(:a, :b)
Point = Data.define(:x)
class Kid < Pair; end
class Plain; end
class Text < String; end
class List < Array; end
class Own; def self.new(*) = :own; end
plain = Plain.new
class Class; undef_method :new; end
def try
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message}"
end
try { Struct.new(:a).members }
try { Struct.new(:a, keyword_init: true).members }
try { Struct.new(:a) { def z = 1 }.instance_methods(false).sort }
try { Struct.send(:new, :a).members }
try { Struct.method(:new).call(:a).members }
try { [Pair.new(1, 2).to_a, Pair[1, 2].to_a, Kid.new(3, 4).to_a] }
try { [Point.new(1).x, Point.new(x: 2).x, Point[3].x] }
try { [String.new("a"), Text.new("b"), Array.new(2, 0), List.new(1, 0)] }
try { Thread.new { 1 }.value }
try { Proc.new { 2 }.call }
try { Own.new }
try { Plain.new }
try { Hash.new }
try { Object.new }
try { RuntimeError.new("x") }
try { Set.new }
try { Class.new }
try { Plain.send(:new) }
p [Struct, Pair, Point, String, Text, Own, Plain, Hash, Object].map { |c| c.respond_to?(:new) }
p plain.class, Plain.allocate.class
class << Struct; undef_method :new; end
try { Struct.new(:a) }
try { Pair.new(1, 2).to_a }
try { Struct.respond_to?(:new) }
try { Hash.method(:new) }
try { Pair.method(:new).call(5, 6).to_a }
try { Own.method(:new).call }
try { [Hash.new, Plain.new, Pair.new(1, 2).to_a] }
