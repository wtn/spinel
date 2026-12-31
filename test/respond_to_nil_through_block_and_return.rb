# A nil that reaches a String parameter through a yield, a lambda's or a
# proc's parameter, or another method's return answers respond_to? as nil
# does, and an Integer or Float one through a copy takes the nil
def ask(s)
  p s.respond_to?(:upcase), s.nil?
end
ask("z")

def one = yield(nil)
one { |v| ask(v) }
def two(a) = yield(a)
two(nil) { |v| ask(v) }
two("a") { |v| ask(v) }

take = ->(v) { ask(v) }
take.call(nil)
take.call("b")
held = proc { |v| ask(v) }
held.call(nil)

def id(x) = x
ask(id(nil))
ask(id("c"))

def succ_of(n) = p(n.respond_to?(:succ), n.nil?)
def by_copy(x)
  y = x
  succ_of(y)
end
succ_of(1)
by_copy(nil)

def floor_of(n) = p(n.respond_to?(:floor), n.nil?)
def float_copy(x)
  y = x
  floor_of(y)
end
floor_of(1.5)
float_copy(nil)
