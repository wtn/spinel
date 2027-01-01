# A class method of the class's own, read as an UnboundMethod through the singleton class.
class Maker
  def self.build(a, b = 2, *rest, key:) = a
  class << self
    def one(a) = a
    private def hidden = 1
    p instance_method(:one).arity
  end
end
module Helper
  def self.help(&block) = 1
end

p Maker.singleton_class.public_instance_method(:one).parameters
m = Maker.singleton_class.instance_method(:build)
p m.class, m.name, m.arity, m.owner, m.parameters
p m == Maker.method(:build).unbind
p Helper.singleton_class.instance_method("help").parameters
p Maker.singleton_class.instance_method(:hidden).name
begin
  Maker.singleton_class.public_instance_method(:hidden)
rescue NameError => e
  puts e.message
end

class Maker
  def self.build(a, b, c) = a
end
p Maker.singleton_class.instance_method(:build).arity
