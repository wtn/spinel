require_relative "protect_exit"
class Thrower
  def initialize(value) = @value = value
  def call = throw(:out, @value)
end
class Raiser
  def call = raise(ArgumentError, "raised")
end
class Quiet
  def call = ProtectExit.swallow(Thrower.new("inner"))
end
class Plain
  def call = 3
end
def leave(list)
  ProtectExit.yielded(1, list) { |v| return [:returned, v] }
  :not_reached
end
thrower = Thrower.new("value")
p catch(:out) { ProtectExit.swallow(thrower) }
p catch(:out) { ProtectExit.swallow(Raiser.new) }, ProtectExit.swallow(Plain.new)
p catch(:out) { ProtectExit.again(thrower) }
list = []
p catch(:out) { ProtectExit.pass(thrower, list); :not_reached }, list
p catch(:out) { ProtectExit.ensured(thrower, list); :not_reached }, list
p catch(:out) { ProtectExit.ensured_call(thrower, Quiet.new); :not_reached }
p catch(:out) { ProtectExit.ensured_call(thrower, Thrower.new("second")); :not_reached }
p catch(:out) { ProtectExit.rescued(thrower); :not_reached }
p catch(:out) { ProtectExit.rescued2(thrower); :not_reached }
p ProtectExit.rescued(Raiser.new), ProtectExit.rescued2(Raiser.new)
begin
  ProtectExit.ensured(Raiser.new, list)
rescue ArgumentError => e
  p e.message, list
end
begin
  catch(:out) { ProtectExit.ensured_call(thrower, Raiser.new) }
rescue ArgumentError => e
  p e.message
end
list = []
p ProtectExit.yielded(2, list) { |v| break [:broke, v] }, list
p leave(list), list
p catch(:out) { [1, 2].each { |i| ProtectExit.ensured(Thrower.new("at #{i}"), list) } }, list.size
p catch(:out) { catch(:in) { ProtectExit.pass(thrower, list) }; :not_reached }
begin
  ProtectExit.swallow(Raiser.new)
  raise "after"
rescue => e
  p e.message
end
p((begin; ProtectExit.rescued2(thrower); rescue UncaughtThrowError => e; e.message; end))
# another fiber stops an exit between rb_protect and rb_jump_tag
class Resumer
  def initialize(fiber) = @fiber = fiber
  def call = @fiber&.resume
end
def broke(n, fiber) = ProtectExit.between(n, Resumer.new(fiber)) { |v| break ["broke", "value #{v}"] }
def returned(n, fiber) = ProtectExit.between(n, Resumer.new(fiber)) { |v| return ["returned", "value #{v}"] }
def threw(n, fiber) = catch(:between) { ProtectExit.between(n, Resumer.new(fiber)) { |v| throw :between, ["threw", "value #{v}"] } }
p broke(1, Fiber.new { broke(2, nil); 3 }), broke(3, Fiber.new { returned(4, nil) }), broke(5, Fiber.new { threw(6, nil) })
p returned(1, Fiber.new { broke(2, nil) }), returned(3, Fiber.new { returned(4, nil) }), returned(5, Fiber.new { threw(6, nil) })
p threw(1, Fiber.new { broke(2, nil) }), threw(3, Fiber.new { returned(4, nil) }), threw(5, Fiber.new { threw(6, nil) })
