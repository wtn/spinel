# `x.a = v` is v through a writer the program gives a builtin class, whatever the writer returns
class Numeric
  def zz=(v)
    $seen = [self, v]
  end
end
class Object
  def ok=(v)
    true
  end
end
class Integer
  def yy=(v)
    :ret
  end
end

x = 5
p(x&.zz = 4)
p $seen
p(x.zz = 6)
p(x&.ok = 4)
if (x&.ok = false) then p 1 else p 2 end

def f(n) = (n&.yy = n + 1)
p f(1)
y = [nil, 2][ARGV.size]
p(y&.yy = puts("not run"))
z = [2, nil][ARGV.size]
p(z&.yy = 9)
p((z.yy = [1, 2]).size)
p([1, 2].map { |i| i.yy = i * 10 })

[5, 1.5, 2**70, :s, "s", true, [1]].each { |v| p(v&.ok = 4) }
s = :a
p(s&.ok = 4)
t = true
p(t.ok = 4)

# a statement's call on a boxed receiver
w = [nil, 2**70, 2]
w[1].zz = 5
p $seen
w[2].yy = 6
w[1].yy = 7
p w[1]

class SetterFirst
  def zz=(v)
    puts :first
  end
end

class SetterSecond
  def zz=(v)
    puts :second
  end
end

SetterTarget = SetterFirst.new
p(SetterTarget.zz = (SetterTarget = SetterSecond.new; 4))

# what only looks like the assignment keeps the method's own value
# (an Array's writer: an Integer's Method is boxed under promote)
class Array
  def yy=(v)
    :array_ret
  end
end
p defined?(x.yy = 2)
p defined?(f(x.yy = 2))
p [1].method(:yy=).call(4)
p [1].method(:yy=).(4)
p [1].method(:yy=)[4]
p [1].method(:yy=).to_proc.call(4)
p [3, 4].map(&[1].method(:yy=))
p [1].method(:yy=).unbind.bind([2]).call(4)
p x.send(:yy=, 4)
p x.public_send(:yy=, 4)

require "forwardable"
class Holder
  extend Forwardable
  def_delegator :@x, :yy=
  def initialize(x) = @x = x
end
p Holder.new([1]).send(:yy=, 4)

# a receiver that takes the writer by method_missing keeps the method's answer
require "delegate"
p(SimpleDelegator.new([]).yy = 1)
class Catch
  def method_missing(n, *x) = :caught
  def respond_to_missing?(n, p = false) = true
end
p(Catch.new.yy = 1)

class TrueClass
  def yy=(v)
    :yes
  end
end
class FalseClass
  def yy=(v)
    "no"
  end
end
class NilClass
  def yy=(v)
    :none
  end
end
bool = ARGV.size == 0
p(bool.yy = 1)
p((!bool).yy = [2])
p(nil.yy = 3)

# a String value, and a `&.` statement on a receiver that may be nil
p(5.yy = "s")
p((5.yy = "ab").upcase)
class Hash
  def yy=(v)
    false
  end
end
h = [{}, nil][ARGV.size]
h&.yy = f(1)
p(h&.yy = "t")

# a subclass of the builtin class takes the builtin's writer
class Stack < Array; end
class Name < String; end
p(Stack.new.yy = 1)
class String
  def yy=(v)
    "writer"
  end
end
p(Name.new("x").yy = "v")
