# The ivars `@__sp_...` that a method of a reopened builtin class writes: the map of
# the runtime keeps them, and the lists leave them out. An ivar of a class too.
class Array
  def tag!(v) = (@__sp_t = v; @k = 1; self)
  def tag = @__sp_t
end
class String
  def tag!(v) = (@__sp_t = v; self)
  def tag = @__sp_t
end
a = [1].tag!(3)
p a.tag, a.instance_variables, a.dup.tag, a, a.instance_variable_defined?(:@__sp_t)
begin
  a.remove_instance_variable(:@__sp_t)
rescue NameError => e
  p e.message
end
s = (+"z").tag!(4)
p s.tag, s.instance_variables, s.dup.tag, s.dup.instance_variables
r = Random.new(1)
r.instance_eval { @__sp_r = 1 }
p r.instance_variables, r.inspect.include?("__sp_"), r.instance_eval { @__sp_r }
c = Class.new { @__sp_n = 0; def self.hit = @__sp_n += 1 }
c.hit
d = c.dup
p d.hit, d.hit, c.hit, c.instance_variables, c.instance_variable_get(:@__sp_n)
p eval("@__sp_e = 5; @__sp_e"), self.instance_variables, binding.eval("@__sp_e")
g = ThreadGroup.new
p g.instance_variables, g.inspect.include?("__sp_"), Class.new(Thread::Queue).new.instance_variables
o = Object.new
class << o
  def seal(v) = singleton_class.instance_eval { @__sp_s = v; @k = 1 }
  def sealed = singleton_class.instance_eval { [@__sp_s, @k] }
end
o.seal(4)
p o.sealed, o.clone.sealed, o.singleton_class.instance_variables
