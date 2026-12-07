# `super` from a method a reopened Module defines, called on a class or a module,
# reaches the instance method of Object, which a class object is an instance of.
class Object
  def hello
    :object
  end

  def twice(x, y = 1)
    [x * 2, y]
  end

  def label(prefix: "o")
    "#{prefix}:#{self.class}"
  end
end

class Module
  def hello
    name.nil? ? super : :module
  end

  def twice(x, y = 5)
    name.nil? ? super : [x, y]
  end

  def label(prefix: "m")
    name.nil? ? super(prefix: "anon-#{prefix}") : "named"
  end
end

module Named
end

class Klass
end

p Named.hello, Klass.hello
p Class.new.hello, Module.new.hello
p Named.twice(3), Class.new.twice(3), Class.new.twice(3, 4)
p Named.label, Class.new.label(prefix: "z")
