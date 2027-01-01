# spinel: gc-stress
# instance_variable_get, _set, _defined? and instance_variables on a receiver
# known to be a Thread or a Fiber: they were refused, where a receiver of
# several types kept the variable.
t = Thread.new { 1 }
p t.instance_variable_get(:@ctx), t.instance_variable_defined?(:@ctx), t.instance_variables
p t.instance_variable_set(:@ctx, [6, "b" * 2])
t.instance_variable_set("@own", "a" * 3)
p t.instance_variable_get(:@ctx), t.instance_variable_defined?(:@ctx), t.instance_variables
p t.thread_variables, t.value
p [t, 1][0].instance_variable_get(:@own)
p t.remove_instance_variable(:@own), t.instance_variables

f = Fiber.new { Fiber.current.instance_variable_set(:@y, 2); Fiber.yield 3; Fiber.current.instance_variable_get(:@y) }
p f.instance_variables, f.resume, f.instance_variable_get(:@y)
f.instance_variable_set(:@y, "y" * 3)
p f.resume, Fiber.new { 3 }.instance_variables

ts = 3.times.map do |i|
  Thread.new { Thread.current.instance_variable_set(:@n, "t#{i}"); Thread.pass; Thread.current.instance_variable_get(:@n) }
end
p ts.map(&:value), ts.map { |u| u.instance_variable_get(:@n) }

name = ["@a", "@b"].last
Thread.main.instance_variable_set(name, :m)
p Thread.current.instance_variable_get(:@b), Thread.current.instance_variable_get(name)

t.freeze
begin
  t.instance_variable_set(:@ctx, 1)
rescue => e
  p e.class
end
p t.instance_variable_get(:@ctx)
