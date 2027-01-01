# `B &&= v` on a constant that a class or module header made replaces the
# class or module, which is true. A read ahead of the write has the old one.
module Flag; ON = true; end
module Other; ON = false; end
before = Flag
p Flag::ON, before
Flag &&= Other
p Flag::ON, Flag
p before, before::ON

class Plain
  def self.make = new
  def hi = 1
end

class Loud < Plain
  def hi = 2
end

p Plain.make.hi
Plain &&= Loud
p Plain.make.hi, Plain.new.hi, Plain

module Outer; module Inner; ON = true; end; end
p Outer::Inner
module Outer; Inner &&= Other; end
p Outer::Inner, Outer::Inner::ON

# a method ahead of the write that nothing can call before it
class First; def self.id = 1; end
def read = First.id
class Second; def self.id = 2; end
First &&= Second
p read, First.id

# the plain write, read ahead of it
module Old; ID = 1; end
module New; ID = 2; end
kept = Old
Old = New
p kept, kept::ID, Old, Old::ID
