# A Module method called only by a literal public_send name is copied onto the
# class, and a Class method keeps its place ahead of a Module method of that name
class Module
  def hi = puts("hi")
  def superclass = :wrong
end

class Bar; end

Bar.public_send(:hi)
p Bar.superclass
