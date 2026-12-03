# A local a block assigns a Proc to, beside its own nil, handed to a send as
# the &block: it is no block that is nil at every call, so the send keeps it.
def run_nested(o, m)
  b = nil
  [1].each { b = proc { |x| x == 2 } }
  o.__send__(m, &b)
end
p run_nested("b", :upcase)
p run_nested([1, 2, 2], :count)
p run_nested([1, 2], :map)
