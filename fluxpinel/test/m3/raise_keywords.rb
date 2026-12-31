# The keywords of raise other than cause: are one Hash, as in CRuby: the
# argument of exception, or the backtrace after a message.
class E < StandardError
  def initialize(message = "none", k: 0) = super("#{message} #{k}")
end

class Made
  def exception(*args, **keywords) = RuntimeError.new("#{args} #{keywords}")
end

def show
  yield
rescue Exception => e
  p [e.class, e.message, e.cause&.message]
end

def pass(*args, **keywords) = raise(*args, **keywords)

why = RuntimeError.new("why")
show { raise E, k: 3 }
show { raise E, k: 3, cause: why }
show { raise E, "m", k: 3 }
show { raise E, "m", k: 3, cause: why }
show { raise E, "m", cause: why }
show { raise E, "m", nil, k: 3 }
show { raise E.new("i"), k: 3 }
show { raise Made.new, k: 3, cause: why }
show { raise "m", k: 3, cause: why }
show { raise k: 3 }
show { raise cause: why }
show { pass E, k: 3 }
show { pass E }

waiting = Thread.new { show { sleep } }
Thread.pass until waiting.stop?
waiting.raise(E, k: 3, cause: why)
waiting.join

fiber = Fiber.new { show { Fiber.yield } }
fiber.resume
fiber.raise(E, k: 3)
fiber = Fiber.new { Fiber.yield }
fiber.resume
show { fiber.raise("m", k: 3) }
