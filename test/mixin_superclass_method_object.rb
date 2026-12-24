# A Method made on a class with a mixin of its own finds the method a mixin of the superclass brings, whether a method
# body or a class body runs either mixin, and there is none while no mixin has run.
def try = yield rescue puts("#{$!.class}: #{$!.message}")

module Outer; def b = [:outer, (defined?(super) ? super : :top)]; end
module Inner; def b = :inner; end
class Base; end
class Sub < Base; end
def mix_sub = Sub.prepend(Outer)
def mix_base = Base.include(Inner)

def ask
  try { p Sub.new.method(:b).owner }
  try { p Sub.new.method(:b).call }
  try { p Sub.instance_method(:b).owner }
  try { p Sub.instance_method(:b).bind(Sub.new).call }
  try { p Sub.new.b }
  try { p Sub.method_defined?(:b) }
end
ask
mix_base
ask
mix_sub
ask

module Deep; def d(x = 1) = [:deep, x]; end
module Mid; def d(x = 1) = [:mid, super]; end
class Root; end
class Trunk < Root; end
class Leaf < Trunk; end

def ask_deep
  try { p Leaf.new.method(:d).unbind.owner }
  try { p Leaf.new.d(2) }
  try { p Leaf.method_defined?(:d) }
end
ask_deep
class Leaf; prepend Mid; end
ask_deep
class Trunk; include Deep; end
ask_deep
class Root; include Deep; end
ask_deep

class Ghost
  def respond_to_missing?(name, all = false) = name == :b
  def method_missing(name, *) = [:missing, name]
end
try { p Ghost.instance_method(:b).owner }
class Ghost; include Inner; end
try { p Ghost.instance_method(:b).owner }
