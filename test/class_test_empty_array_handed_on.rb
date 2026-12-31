# A class test on a parameter that takes another method's empty literal:
# the forwarding parameter is typed an Array a round before the one it is
# handed on to, which holds its default's Integer until then.
def kind(o = 0) = (if o.is_a?(Array) then :a elsif o.is_a?(Hash) then :h else :n end)
def one(o = []) = kind(o)
def two(o = {}) = one(o)
p one([]), two([]), one, kind

def pick(o = 0) = (case o when Array then :a when Hash then :h else :n end)
def hand(o = []) = pick(o)
p hand([]), hand, pick(5)

class Base
  def m(o = 0) = (if o.is_a?(Array) then :a else :n end)
end
class Sub < Base
  def m(o = []) = super(o)
end
p Sub.new.m([]), Sub.new.m, Base.new.m

# ...and one that hands it on through an alias, a Method or a yield
def sort(o = 0) = (if o.is_a?(Array) then :a else :n end)
alias sort_of sort
def by_alias(o = []) = sort_of(o)
p by_alias([]), by_alias, sort
def form(o = 0) = (if o.is_a?(Array) then :a else :n end)
def by_method(o = []) = method(:form).call(o)
p by_method([]), by_method, form
def type(o = 0) = (if o.is_a?(Array) then :a else :n end)
def give(o) = yield(o)
p give([], &method(:type)), type
