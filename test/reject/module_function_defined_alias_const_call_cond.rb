# a constant that is the module itself, or may be, asks the module's own method: the answer is the one in effect when the if runs
module SW
  def old(a) = [:old, a]
  X = self
  if defined?(X.m)
    def m(a) = [:new, a]
  else
    def m(a) = [:old, a]
  end
  module_function :m
end
p SW.m(5)
