# method(name) where an object of a method_missing class has the name by itself
class Base
  def respond_to_missing?(name, all = false) = name == :go || name == :run
  def method_missing(name, *args) = name == :go || name == :run ? [:missing, args] : super
end
class Own < Base
  def go(*args) = [:own, args]
  def run(*args) = [:own, args]
end
module Runs
  def run(arg) = [:module, arg]
end
single = Base.new
def single.go(arg) = [:single, arg]
extended = Base.new
extended.extend(Runs)
def go(v)
  m = v.method(:go)
  p m.call(1)
end
def run(v)
  m = v.method(:run)
  p m.call(1)
end
go(single)
go(Own.new)
run(extended)
run(Own.new)
