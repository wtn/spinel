# A superclass that is a parameter of the method is not known when the class is made.
def make(base) = Class.new(base) { def hi = 1 }
p make(Class.new { def x = 2 }).new.hi
