# The hooks that the program gives to Module, Class and Object: inherited,
# method_added and singleton_method_added are called for a class with no hook
# of its own, and super of a hook stops at the builtin one

$log = []

module Watch
  def method_added(name) = $log << [:watched, self, name]
end

class Module
  prepend Watch
  def singleton_method_added(name) = $log << [:single, self, name]
  def included(base) = $log << [:included, self, base]
end

class Class
  def inherited(sub) = $log << [:inherited, self, sub.name]
end

class Object
  def inherited(sub) = $log << [:object, self]
  def extended(base) = $log << [:object, self]
end

def flush
  $log.each { |entry| p entry }
  $log = []
end
flush

class Top
  def one = 1
  attr_reader :two
  alias three one
  def self.four = 4
  class << self
    def five = 5
  end
end
class Below < Top; end
Class.new(Below)
flush
Struct.new(:a)
Data.define(:b)
$log.each { |kind, owner| p owner if kind == :inherited }
$log = []

module Plain
  def six = 6
end
class Top
  include Plain
  public :six
  private :six
end
flush

class Own
  def self.inherited(sub)
    $log << [:own, sub.name]
    super
  end

  def self.method_added(name)
    $log << [:own, name]
    super
  end

  def seven = 7
end
class OwnBelow < Own; end
flush

module Quiet
  def self.extended(base)
    $log << [:own, base]
    super
  end
end
Top.extend(Quiet)
flush

Top.dup
Top.clone
p $log.map { |entry| entry[2] }.sort
$log = []

# the runtime's own classes call no hook
require "set"
Set.new([1]).to_a
p [1, 2].lazy.map { |v| v + 1 }.to_a
flush
class Set
  def eight = 8
end
flush
class Kept < Set; end
class Keeper < Set
  def self.inherited(sub)
    $log << [:own, sub.name]
    super
  end
end
class KeptBelow < Keeper; end
p $log.reject { |entry| entry[0] == :watched }
