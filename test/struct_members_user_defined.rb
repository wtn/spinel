# self.class.members in a method of a `class X < Struct` base, in a program
# that defines `members` itself: as an instance method of another class, and
# as a class method of a Struct class.
class Opts < Struct
  def mems
    self.class.members
  end
end

A = Opts.new(:a, :b)

class Over < Opts.new(:z)
  def self.members = [:override]
end

class Plain
  def members = [:plain]
  def go = members
end

class Sub < A
  def extra = 1
end

p A.new(1, 2).mems
p Over.new(1).mems
p Sub.new(3, 4).mems
p Over.members
p Plain.new.go

D = Data.define(:w, :h) do
  def mems = self.class.members
end
p D.new(1, 2).mems
