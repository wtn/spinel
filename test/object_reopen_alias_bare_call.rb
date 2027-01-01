# A method the program adds to Object: called bare through an alias, taken as
# a Method in a block, and reading the name of the method or its file.

class Object
  def plain(a, k: 2) = [a, k]
  alias plain2 plain
  alias_method :plain3, :plain2
  def once = yield(1)
  alias once2 once
  def own_name = __method__
  def own_dir = __dir__.class
end

p plain2(1), plain3(1, k: 3), self.plain2(4)
p [1, 2].map { |x| plain2(x) }
p once2 { |x| x + 2 }, 5.once2 { |x| x * 3 }, "s".once2 { |x| [x] }
p own_name, own_dir, 1.own_name, nil.own_dir

class Box
  def call_alias = plain3(7)
  def call_block = once2 { |x| x + 10 }
end
p Box.new.call_alias, Box.new.call_block

# a Method of it, taken in a block
def run = yield
p run { method(:plain).call(1) }
p [1, 2].map { |x| method(:plain).call(x, k: x) }

# the alias at the top level: a later def, a removal and a call ahead of it
class Object
  def inner(a) = a + 1
end
class Box
  def call_inner = inner2(4)
end
p((Box.new.call_inner rescue :none))
alias inner2 inner
alias inner3 inner2
p inner2(4), inner3(5), Box.new.call_inner
class Object
  def inner(a) = a + 100
end
p inner(4), inner2(4), Box.new.call_inner
class Object
  remove_method :inner2
end
p((Box.new.call_inner rescue :none))

# both in Kernel
module Kernel
  def kern(a) = block_given? ? yield(a) : a
  alias kern2 kern
  alias_method :kern3, :kern2
end
p kern2(3), kern3(3) { |x| x * 2 }, 1.kern2(4) { |x| [x] }
class Box
  def call_kern = kern3(6)
end
p Box.new.call_kern

# an alias in a reopened builtin class of a method that yields
class Integer
  def up = yield(self + 1)
  alias up2 up
end
class Array
  def sized = yield(size)
  alias_method :sized2, :sized
end
p 1.up2 { |x| x * 5 }, [1, 2].sized2 { |x| x * 5 }

# in a class method
class Object
  def shared = yield(self)
  alias shared2 shared
  alias_method :shared3, :shared2
  def owned = :object
  alias owned2 owned
end
class Side
  def self.run = shared2 { |x| [x, 1] }
  def self.run3 = shared3 { |x| [x, 3] }
  def self.owned2 = :side
  def self.own = owned2
end
class SideSub < Side
end
module SideMod
  def self.run = [owned2, shared3 { |x| x }]
end
p Side.run, SideSub.run3, Side.own, SideMod.run
