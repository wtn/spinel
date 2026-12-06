# --int-overflow=promote: a computed send whose receiver may be a class
# value, where the program's only `inherited` is an instance method that
# returns an Integer. The Integer result is a poly slot under promote, so
# the class value returns nil (Class#inherited), as CRuby does. (Under the
# other lanes the slot is an Integer, which cannot be nil.)
class Rec
  def inherited(arg) = 7
  def pick(arg) = arg
end

def call_with(record, name, arg)
  record.send(name, arg)
end

class Kid; end

p call_with(Rec.new, :pick, 1)
p call_with(Rec.new, :inherited, 2)
p call_with(Kid, :inherited, Kid)
