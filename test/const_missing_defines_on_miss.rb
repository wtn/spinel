# The hook defines the constant: the first read calls it, later reads find
# the constant.
class Lazy
  def self.const_missing(name)
    puts "miss #{name}"
    case name
    when :Late then Lazy.const_set(:Late, 42)
    when :Text then Lazy.const_set(:Text, "s")
    when :List then Lazy.const_set(:List, [1, 2])
    else super
    end
  end
  def self.bare = Late
  def self.list = List
  SET = 7
  def self.set = SET
end
p Lazy.bare, Lazy.bare, Lazy::Late
p Lazy::Text, Lazy::Text
p Lazy.list, Lazy::List.size
p Lazy.set, Lazy::SET
begin
  Lazy::Nope
rescue NameError => e
  p e.message
end

# An assignment that does not run: the hook's value, of another class than
# the constant's.
module Cond
  def self.const_missing(name) = "hook #{name}"
  Off = 1 if ARGV.size > 5
  On = 2 if ARGV.empty?
end
p Cond::Off, Cond::On

# A read ahead of the assignment in the class body, and one behind it.
class Order
  def self.const_missing(name) = "early #{name}"
  def self.read = Flag
  FIRST = read
  Flag = :on
  SECOND = read
end
p Order::FIRST, Order::SECOND

# An inherited hook, and one a module the class extends has.
class Base
  def self.const_missing(name) = "#{self} #{name}"
end
class Kid < Base
  Maybe = 3 if ARGV.size > 5
end
p Kid::Maybe
module Loader
  def const_missing(name) = "loader #{name}"
end
module Auto
  extend Loader
  Table = { a: 1 } if ARGV.size > 5
end
p Auto::Table

# A method whose read runs before the hook's def and after it.
module Later; end
def read_gone = Later::Gone
def call_hook = Later.const_missing(:Direct)
[1, 2].each do |i|
  begin
    p read_gone
  rescue NameError => e
    p [e.class, e.message]
  end
  begin
    p call_hook
  rescue NameError => e
    p [e.class, e.message]
  end
  next if i == 2
  module Later
    def self.const_missing(name) = "late #{name}"
  end
end
blk = -> { Later::InBlock }
p blk.call

# A name the program assigns, read before the hook's def: NameError.
module Before
  Maybe = 1 if ARGV.size > 5
end
begin
  p Before::Maybe
rescue NameError => e
  p e.message
end
module Before
  def self.const_missing(name) = "then #{name}"
end
p Before::Maybe
