# A Method of a top-level def made where self is a class, one whose def calls a helper that reads self, and the unbind
# of one that another def returns.
def who = self.to_s
def show(a, b = 2, *c) = [who, a, b, c]
def five = 5

class K
  TABLE = { who: method(:who) }

  def self.direct = method(:who).call
  def self.make = method(:show)
  def self.held = method(:five)
  def self.each_one = [1, 2].map(&method(:show))

  class << self
    def inner = method(:who).call
  end
end

class L < K; end

module Tool
  def self.run = method(:who).call
end

p K.direct, K.inner, L.direct, Tool.run
p K.make.call(1), K.make.arity, K.make.receiver, K.make.owner, L.make.receiver
p K.held.call, K.held.receiver
p K.each_one
p K::TABLE[:who].call

# the helper runs on the receiver of the Method
p 7.method(:show).call(:x), :sym.method(:show).call(:y, :z)

# another def returns the Method
def get(name) = name ? method(:who) : method(:five)
def get_unbound = method(:who).unbind
m = get(true)
p m.unbind.bind(7).call, get(nil).unbind.bind("s").call
p get_unbound.bind(:a).call, get_unbound.bind_call(1.5)
p K.make.unbind.bind([1]).call(3)
