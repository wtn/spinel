# Object's method undefined on a builtin class that has none of its own: typed receivers raise, others answer.
class Object; def other = :other; end
class Float; undef_method :other; end
def show
  yield
rescue NoMethodError => e
  e.message
end
f = 1.5
s = "s"
p show { f.other }, show { s.other }, show { 2.5.other }
p f.respond_to?(:other), s.respond_to?(:other)
