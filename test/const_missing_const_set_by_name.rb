# const_set with the hook's parameter as the name: the hook runs once for
# each constant, and later reads find the constant.
class Lazy
  def self.const_missing(name)
    puts "miss #{name}"
    const_set(name, name.to_s.downcase)
  end
  def self.bare = Inner
end
p Lazy::Late, Lazy::Late
p Lazy.bare, Lazy.bare

# An explicit receiver, an inherited hook: the constant is the receiver's.
class Base
  def self.const_missing(name) = Base.const_set(name, [name])
end
class Kid < Base; end
p Kid::Maybe, Base::Maybe, Base::Own

# self is the class the name is read in.
class Fam
  def self.const_missing(name) = const_set(name, "#{self} #{name}")
end
class One < Fam; end
class Two < Fam; end
p One::Same, Two::Same, One::Same
p Fam::Top

# A hook in `class << self`, and a call of the hook the program writes.
module Auto
  class << self
    def const_missing(name)
      v = "auto #{name}"
      Auto.const_set(name, v)
    end
  end
end
p Auto::First, Auto::First
p Auto.const_missing(:Direct), Auto::Direct

# A hook that defines some names and raises for the others.
module Reg
  def self.const_missing(name)
    return super unless name == :Good
    const_set(name, 1)
  end
end
p Reg::Good
begin
  Reg::Bad
rescue NameError => e
  p e.message
end
p Reg::Good + 1

# const_set with no receiver and a literal name in a class method.
class Maker
  def self.table = const_set(:Table, { a: 1 })
  def self.count = const_set(:Count, 2)
end
Maker.table
Maker.count
p Maker::Table, Maker::Count

# Two const_set calls in one hook.
class Pick
  def self.const_missing(name)
    if name == :Odd
      Pick.const_set(name, 1)
    else
      Pick.const_set(name, 2)
    end
  end
end
p Pick::Odd, Pick::Even, Pick::Odd + Pick::Even

# The receiver is another class with the same last name: the constant is
# set on that class.
class Cache
  def self.const_missing(name) = Other::Cache.const_set(name, 7)
end
module Other; class Cache; end; end
p Cache::Entry
p Other::Cache::Entry
p Cache.const_defined?(:Entry, false)

# A subclass and its sibling: each has its own constant.
class Shape
  def self.const_missing(name) = const_set(name, "#{self} #{name}")
end
class Circle < Shape; end
class Square < Shape; end
p Circle::Unit, Square::Unit, Circle::Unit
p Shape.const_defined?(:Unit, false)

# A class header written from Object inside a module.
module Wrap
  class ::Rooted
    def self.table = const_set(:Table, 1)
  end
end
Rooted.table
p Rooted::Table

# A written call of the hook with a String name.
class Named
  def self.const_missing(name) = Named.const_set(name, name.to_s)
end
p Named.const_missing("Entry"), Named::Entry
