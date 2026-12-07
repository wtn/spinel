# A singleton respond_to_missing? on one object leaves the class's own asked
# of the other instances, also beside singleton respond_to? definitions.
class Base
  def respond_to_missing?(n, priv = false) = n == :base_rm
end

a = Base.new
def a.respond_to?(n, priv = false) = n == :single || super
b = Base.new
c = Object.new
def c.respond_to?(n, priv = false) = n == :cs
def c.respond_to_missing?(n, priv = false) = n == :cm
d = Object.new
def d.respond_to_missing?(n, priv = false) = n == :dm
e = Base.new
def e.respond_to_missing?(n, priv = false) = n == :em || super

[a, b, c, d, e, Base.new, 5].each do |x|
  p [x.respond_to?(:single), x.respond_to?(:base_rm), x.respond_to?(:cs), x.respond_to?(:cm),
     x.respond_to?(:dm), x.respond_to?(:em), x.respond_to?(:zz)]
end
