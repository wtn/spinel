# method(name) where a subclass of the receiver's class defines the name
class Base
  def respond_to_missing?(name, all = false) = name == :greet_me
  def method_missing(name, *args) = name == :greet_me ? "base #{args.size}" : super
end
class Own < Base
  def greet_me(*args) = "own #{args.size}"
end
class Plain < Base
end
class Leaf < Own
end
class Other
  def greet_me(*args) = "other #{args.size}"
end

def show(v)
  m = v.method(:greet_me)
  puts "#{v.class}: #{m.call(1)} #{m.name} #{m.arity}"
rescue NameError => e
  puts "#{v.class}: #{e.class}"
end

# a receiver typed as Base
[Base.new, Own.new, Plain.new, Leaf.new].each do |v|
  m = v.method(:greet_me)
  puts "#{v.class}: #{m.call(1)} #{m.name} #{m.arity}"
end
# a receiver of no one class
[Base.new, Own.new, Plain.new, Leaf.new, Other.new].each { |v| show(v) }
