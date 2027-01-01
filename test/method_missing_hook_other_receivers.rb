# method(name) on a mixed receiver where classes of the program have respond_to_missing? and method_missing
module Hooks
  def respond_to_missing?(name, all = false) = name == :greet_me
  def method_missing(name, *args) = name == :greet_me ? "mixed #{args.size}" : super
end
class Base
  def respond_to_missing?(name, all = false) = name == :greet_me
  def method_missing(name, *args) = name == :greet_me ? "base #{args.size}" : super
end
class Own < Base
  def greet_me(*a) = "own #{a.size}"
end
class Mixed
  include Hooks
end
class OnlyMissing
  def method_missing(name, *args) = "only"
end
class Bare
end
class Failure < StandardError
end
def show(v)
  m = v.method(:greet_me)
  puts "#{v.class}: #{m.call(1)}"
rescue NameError => e
  puts "#{v.class}: #{e.class}: #{e.message} #{e.name.inspect} #{e.receiver.inspect}"
end
values = [Base.new, Own.new, Mixed.new, OnlyMissing.new, Bare.new, Failure.new("x"), ArgumentError.new("y"), 5, 2**70,
          "s", nil, true, :a, 1.5, [1], {a: 1}, 1..2, Object.new]
values.each { |v| show(v) }
p 5.method(:succ).call, [:a, 1].first.method(:to_s).call, [:abc, 1].first.method(:size).call
