# spinel: reject-subclass: a def in a block handed to instance_eval as `&b`
# CRuby puts the def on the object instance_eval runs the Proc on. The block
# is compiled where it is written, so the method landed on main and the call
# below raised NoMethodError.
def ns(&b)
  o = Object.new
  o.instance_eval(&b)
  o
end
x = ns do
  def hello = 1
end
p x.hello
