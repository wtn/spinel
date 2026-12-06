# A computed send whose receiver may be a class value, where the program's
# only `inherited` is an instance method that returns an Integer or nil: the
# result slot can be nil, and the class value returns nil (Class#inherited).
class Maybe
  def inherited(arg) = ARGV.empty? ? nil : 3
  def pick(arg) = arg
end

def call_with(record, name, arg)
  record.send(name, arg)
end

class Kid; end

p call_with(Maybe.new, :pick, 1)
p call_with(Maybe.new, :inherited, 0)
p call_with(Kid, :inherited, Kid)
