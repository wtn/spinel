# A method_missing that forwards `...` into a send passes the block of the
# missing call on, directly or through a forwarder it calls; no call names
# method_missing, so its callers cannot say whether one comes.

class Direct
  def method_missing(name, ...) = __send__(:target, name, ...)
  def respond_to_missing?(*) = true
  def target(name, x = nil, &blk) = [name, x, blk ? blk.call : :noblk]
end

d = Direct.new
p d.zz(1) { :blk }
p d.zz(1)
p d.zz { :only }

class Chain
  def method_missing(name, ...)
    name.start_with?("go_") ? forward(name, ...) : raise(NoMethodError.new("no #{name}", name))
  end
  def respond_to_missing?(name, priv = false) = name.start_with?("go_")
  def forward(name, ...) = send(:target, name, ...)
  def target(name, *rest, &blk) = [name, rest, blk ? blk.call(rest.size) : :noblk]
end

c = Chain.new
p c.go_a(1, 2) { |n| n * 10 }
p c.go_b
begin
  c.other
rescue NoMethodError => e
  p e.name
end

# A computed name sent on to another object: the block passes on too
class Proxy
  def initialize(target) = @target = target
  def method_missing(name, ...) = @target.__send__(name, ...)
  def respond_to_missing?(name, priv = false) = @target.respond_to?(name, priv)
end

class Target
  def each_twice(x, by = 1) = [yield(x), yield(x * by)]
end

px = Proxy.new(Target.new)
p(px.each_twice(2) { |v| v + 1 })
p(px.each_twice(2, 3) { |v| -v })
