# a class_eval with a string may write any constant: a `defined?` on a name the program never spells asks the module's own method
module SU
  if defined?(QQ.m)
    def m(a) = [:new, a]
  else
    def m(a) = [:old, a]
  end
  module_function :m
end
Object.class_eval("QQ = SU")
p SU.m(5)
