# where a method of the class yields nil, a spelled `then` leaves the computed send's block as it was
class L
  def go = yield(nil)
  def ot = yield(5)
end
def shown(o, n)
  o.send(n) { |x| r = x.inspect; r }
end
p shown(L.new, "go"), shown(L.new, "ot")
p :then
p "tap".size
