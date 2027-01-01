require_relative "kinds"
module Converts
  def to_int = 12
  def to_f = 1.5
end
module Text
  def to_str = "34"
  def to_i = 99
end
Row = Struct.new(:a) { include Converts }
TextRow = Struct.new(:a) { include Text }
PlainRow = Struct.new(:a)
Point = Data.define(:x) { include Converts }
class Kind
  extend Converts
end
class TextKind
  extend Text
end
class PlainKind
end
module Mod
  extend Converts
end
module Count
  def self.to_i = 7
end
module PlainMod
end
class Bad
  def self.to_i = "x"
  def self.to_f = 3
end
class Raises
  def respond_to?(name, all = false) = name == :to_int ? raise(IOError, "asked") : super
  def to_int = 1
  def to_str = "56"
end
class Throws
  def respond_to?(name, all = false) = name == :to_int ? throw(:out, 1) : super
  def to_i = 8
end
class List < Array
  include Converts
end
class Failure < StandardError
  include Converts
end
single = Object.new
def single.to_int = 5
[Row.new(1), TextRow.new(1), PlainRow.new(1), Point.new(x: 1), Kind, TextKind, PlainKind, Mod, Count, PlainMod, Bad,
 Raises.new, Throws.new, List.new, Failure.new("f"), single, Time.at(3), [1], {a: 1}, 1..2, :a, true, nil, "7", 2.5, 3r, 2**70].each do |v|
  [:integer, :floating].each do |m|
    begin
      p [m, catch(:out) { Kinds.send(m, v) }]
    rescue StandardError => e
      p [m, e.class, e.message]
    end
  end
end
