# spinel: gc-stress
# An instance variable of a Thread or a Fiber is one variable, whether an
# accessor, `@x` in a reopening or a call by name reads or writes it. The calls
# by name were refused on a receiver known to be a Thread or a Fiber, and read
# nil for an accessor's variable on a receiver of several types.
class Thread
  attr_accessor :ctx
  def own = @own ||= [1]
  def own? = defined?(@own)
end
class Fiber
  attr_accessor :tag
  def note(x) = @note = x
end

t = Thread.new { 1 }
p t.instance_variable_get(:@ctx), t.instance_variable_defined?(:@ctx), t.instance_variables, t.own?
t.ctx = "a" * 3
p t.instance_variable_get(:@ctx), t.instance_variable_defined?(:@ctx)
t.instance_variable_set(:@ctx, [6, "b" * 2])
p t.ctx, t.own, t.own?, t.instance_variables, t.instance_variable_get(:@own), t.thread_variables
p t.remove_instance_variable(:@own), t.own?, t.instance_variables
begin
  t.remove_instance_variable(:@own)
rescue NameError => e
  p e.name
end
t.join

f = Fiber.new { 2 }
f.tag = :v
f.note(1.5)
p f.instance_variable_get(:@tag), f.instance_variable_get(:@note), f.instance_variables
f.instance_variable_set(:@tag, 2**70)
p f.tag, Fiber.new { Fiber.current.tag }.resume, Fiber.new { 3 }.instance_variables

def get(x, n) = x.instance_variable_get(n)
def set(x, n, v) = x.instance_variable_set(n, v)
m = [t, "s", f]
p get(m[0], :@ctx), get(m[2], :@tag), get(m[1], :@ctx)
set(m[0], :@ctx, "set")
set(m[2], :@tag, nil)
p t.ctx, f.tag, f.instance_variable_defined?(:@tag)

ts = 3.times.map { |i| Thread.new { Thread.current.ctx = "t#{i}"; Thread.pass; Thread.current.instance_variable_get(:@ctx) } }
p ts.map(&:value), ts.map(&:ctx)

# names that several threads give one Thread
u = Thread.new { 1 }
u.join
4.times.map { |i| Thread.new { 50.times { |n| u.instance_variable_set("@v#{i}_#{n}", n); u.instance_variable_set("@v#{i}_0", n) } } }.each(&:join)
p u.instance_variables.size, 4.times.map { |i| u.instance_variable_get("@v#{i}_0") }

Thread.main.ctx = :main
p Thread.current.instance_variable_get(:@ctx)
u.freeze
begin
  u.ctx = 1
rescue => e
  p e.class
end
p u.ctx
