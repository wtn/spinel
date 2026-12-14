# A call on a String of a name that a run-time visibility edit guards
# (`call` here) raises NoMethodError, and is the value of an assignment to a
# String local.
class Cb
  def call = "cb"
  def self.hide(n) = send(:private, n)
end
Cb.hide(:call)

def assert(test, msg = nil)
  unless test
    msg ||= "Expected to be truthy."
    msg = msg.call if Proc === msg
    puts msg
  end
end

assert(false)
assert(false, "x")
assert(false, -> { "lazy" })
