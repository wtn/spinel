class Base
  private
  def methods = :hidden
end
class Child < Base
end
class Visible < Base
  def methods = :shown
end
class Later
end
class Later
  private
  def object_id = 3
end
def query(obj, flag)
  obj.respond_to?(:methods, flag)
end
p Base.new.respond_to?(:methods)
p Child.new.respond_to?(:methods)
p Visible.new.respond_to?(:methods)
p Later.new.respond_to?(:object_id)
p Later.new.respond_to?(:object_id, true)
[false, true].each { |flag| p query(Child.new, flag) }
p 1.respond_to?(:methods)
p "a".respond_to?(:object_id)
def named(receiver, name, flag)
  receiver.respond_to?(name, flag)
end
[Child.new, Visible.new, 1].each do |receiver|
  [false, true].each do |flag|
    p named(receiver, :methods, flag)
    p query(receiver, flag)
  end
end
[:methods, :object_id].each { |name| p Child.new.respond_to?(name) }
