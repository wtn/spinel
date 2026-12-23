# A def in a block handed to instance_eval as `&b` that only the block itself
# calls, and one handed on to run on main, are built.
def build(&b) = Object.new.instance_eval(&b)
p(build do
  def twice(x) = x * 2
  twice(4)
end)

def here(&b) = instance_eval(&b)
here do
  def three = 3
end
p three
