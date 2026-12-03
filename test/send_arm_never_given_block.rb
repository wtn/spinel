# A send forwarding the method's own &block, beside another send that
# hands its arms a Proc: where the first method is always called blockless,
# its count arm runs blockless, and the second send's count takes its Proc.
def fwd(obj, name, &block) = obj.__send__(name, &block)
p fwd("b", :upcase)
p fwd([1, 2], :count)
p fwd([3, 1], :sort)

def run_nested(o, m)
  b = nil
  [1].each { b = proc { |x| x == 2 } }
  o.__send__(m, &b)
end
p run_nested("b", :upcase)
p run_nested([1, 2, 2], :count)
p run_nested([1, 2], :map)
