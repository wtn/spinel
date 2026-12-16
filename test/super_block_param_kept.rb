# A method that keeps its &b (stores it, or reassigns it) and calls a bare
# super passes the block it was called with to the parent, which yields.
class P
  def self.run = yield
  def run = yield
end

class C < P
  def self.run(&b)
    @blk = b
    super
  end

  def run(&b)
    @blk = b
    super
  end
  attr_reader :blk
end
C.run { p 1 }
c = C.new
c.run { p 2 }
p c.blk.class
p C.instance_variable_get(:@blk).class

class D < P
  def self.run(&b)
    b = proc { p :swapped_class }
    super
  end

  def run(&b)
    b = proc { p :swapped }
    super
  end
end
D.run { p 3 }
D.new.run { p 4 }

class E < P
  def run(&b)
    @seen = b.nil?
    super
  end
end
E.new.run { p 5 }
