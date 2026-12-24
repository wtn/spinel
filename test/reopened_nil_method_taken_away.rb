# A builtin method of nil that the program defines and then removes, beside
# one it defines and keeps, asked in a method, a lambda and a proc.
def ask(x) = x.nil?
la = ->(x) { x.nil? }
class NilClass; def nil? = false; end
class NilClass; remove_method :nil?; end
p ask(nil), la.(nil)

def list(x) = x.to_a
pr = proc { |x| x.to_a }
p list(nil), pr.(nil)
class NilClass; def to_a = [:own]; end
p list(nil), pr.(nil)
