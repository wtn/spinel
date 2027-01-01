# A class method's alias, called on a subclass that overrides the aliased method, runs the aliased body with the
# subclass as self: its bare calls reach the subclass's methods.
class Base
  @tag = "base"
  class << self; attr_reader :tag; end
  def self.build(n) = n == 0 ? [name, tag, __method__] : build(n - 1)
  def self.mk = new
  def self.each_tag = [tag, @tag, yield]
  class << self
    alias make build
    alias_method :again, :make
    alias create mk
    alias with_tag each_tag
  end
end
class Low < Base
  @tag = "low"
  def self.build(n) = "low build"
  def self.mk = "low mk"
  def self.each_tag = "low each_tag"
  def self.run = make(1)
end
class Under < Low; end
class Both < Low
  def self.build(n) = "both, " + super
end

p Base.make(1), Low.make(1), Low.make(0), Under.make(1), Both.make(1)
p Low.again(1), Both.again(0)
p Base.create.class, Low.create.class, Under.create.class
p Low.with_tag { 1 }, Base.with_tag { 2 }
p Low.run, Under.run, Low.send(:make, 1)

# a class held in a variable
p [Base, Low, Under, Both].map { |k| k.make(1) }
p [Base, Low, Under, Both].map { |k| k.again(0) }

# a Method
m = Low.method(:make)
p m.call(0), m.call(1), m.name, m.arity
p Both.method(:again).call(1), Under.method(:make).call(1)
p [1, 0].map(&Low.method(:make))

# a class below the one that overrides the aliased method
class Deep < Low
  @tag = "deep"
  def self.mk = "deep mk"
end
p Deep.make(0), Deep.again(0), [Low, Deep].map { |k| k.make(0) }, Deep.build(0)

# the alias stays the superclass's method
p Low.singleton_methods(false).sort, Low.methods(false).sort, Deep.singleton_methods(false), Low.respond_to?(:make)
p Low.method(:make).owner, Deep.method(:make).owner, Low.method(:build).owner
p [Base, Low].map { |k| k.singleton_methods(false).include?(:make) }
class << Base; alias late build; end
p Low.late(0), Low.method(:late).owner, Low.singleton_methods(false).include?(:late)
