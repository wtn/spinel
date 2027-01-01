# method(:m) finds a class's own accessor, a Struct's member or a delegator ahead of a top-level def of the name.
require "forwardable"

def m = :top
public def size = :top_size

class Shop
  class << self
    attr_accessor :m, "level"
    attr :z
  end
  @m = :shop
  @level = 3
  def self.by_method = [method(:m).call, self.method(:m).call, method("level").call, method(:z).call]
  def self.by_send = [m, self.m, send(:m), public_send(:m)]
  def self.set = method(:m=).call(:set)
  def ask = self.class.m
end
class Stall < Shop
  @m = :stall
end
class Kiosk < Shop; end
p Shop.by_method, Stall.by_method, Kiosk.by_method
p Shop.by_send, Stall.by_send, Kiosk.by_send
p Stall.set, Stall.m, Shop.m, Shop.new.ask, Stall.new.ask

class Item
  attr_accessor :m
  class_eval { attr_reader :size }
  def initialize(m) = (@m = m; @size = 2)
  def by_method = [method(:m).call, self.method(:m).call, method(:size).call]
  def set(v) = method(:m=).call(v)
end
i = Item.new(1)
i.set(5)
p i.by_method, i.m, Item.new(7).method(:m).call

class Hidden
  class << self
    private attr_reader(:m)
  end
  singleton_class.send(:attr_accessor, :level)
  @m = :hidden
  @level = 4
  def self.by_method = [method(:m).call, method(:level).call]
end
p Hidden.by_method
begin
  Hidden.m
rescue NoMethodError => e
  puts e.message
end

Pair = Struct.new(:m, :n) do
  def by_method = [method(:m).call, self.method(:n).call]
end
Point = Data.define(:m) do
  def by_method = method(:m).call
end
p Pair.new(1, 2).by_method, Point.new(3).by_method

# a delegator of a class's own
class Title
  extend SingleForwardable
  def_delegator :name, :size, :m
  def_delegators :name, :upcase, :size
  def self.by_method = [m, self.m, send(:m), method(:m).call, size, upcase]
end
p Title.by_method, m, size

# send on self in an inherited class method reads the class it is called on
class Base
  @count = 1
  def self.count = @count
  def self.by_send = [send(:count), __send__(:count)]
  def self.by_name(n) = send(n)
end
class Derived < Base
  @count = 2
end
p Base.by_send, Derived.by_send, Derived.by_name(:count)

# the writer's parameter has no name
def level = :top
class Gauge
  attr_accessor :level
  def shapes = [method(:level).arity, method(:level=).parameters, method(:level=).inspect[/\(.*?\)/]]
  def pair((a, b)) = a
end
p Gauge.new.shapes, Gauge.instance_method(:level=).parameters
p Gauge.new.method(:pair).inspect[/pair\(.*?\)/]
