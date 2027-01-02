# An object's method defined again with other parameters: a call between the two runs the first

class Shape
  def zz = :class
  def wide(x = 0) = [:class, x]
  def initialize(n) = @n = n
end

module Again
  # optional, then more of them
  def self.optional
    o = Object.new
    def o.zz = 0
    p o.zz, o.send(:zz), [o, 1][0].zz
    def o.zz(x = 5) = x
    p o.zz, o.zz(1), [o, 1][0].zz
    def o.zz(x = 6, y = 7) = [x, y]
    p o.zz, o.zz(1), o.zz(1, 2)
  end

  # rest, keywords, a block
  def self.others
    a = Object.new
    def a.zz(n) = n
    p a.zz(1)
    def a.zz(*r, **k) = [r, k]
    p a.zz(1), a.zz(1, z: 2)
    b = Object.new
    def b.zz = "none"
    puts b.zz.upcase
    def b.zz(k: 3) = k
    p b.zz + 1, b.zz(k: 4)
    c = Object.new
    def c.zz = yield
    p(c.zz { 1 })
    def c.zz(x = 5) = [x, block_given?]
    p c.zz, c.zz(6) { 2 }
  end

  # over a method of the class, which other objects keep: a super passes both the defs replaced
  def self.over
    o = Shape.new(3)
    p o.zz
    def o.zz(x = 5) = [@n, x]
    p o.zz, Shape.new(1).zz
    q = Shape.new(4)
    def q.zz(a) = [:one, a]
    def q.zz(a, b = 1) = [:two, a]
    def q.zz(a) = [:three, super()]
    p q.zz(4)
  end

  # a call ahead of both, which the class's method or Object's answers
  def self.ahead
    o = Shape.new(3)
    p o.wide(1)
    def o.wide = :one
    def o.wide(a) = [:two, a]
    p o.wide(2)
    q = Object.new
    p q.instance_variable_get(:@a)
    def q.instance_variable_get = :one
    def q.instance_variable_get(a) = [:two, a]
    p q.instance_variable_get(2)
  end

  # `class << o` and define_singleton_method
  def self.spelled
    o = Object.new
    class << o
      def zz = 0
    end
    p o.zz
    class << o
      def zz(x = 5) = x
    end
    p o.zz
    o.define_singleton_method(:zz) { |a = 1, b = 2| next :neg if a < 0; [a, b] }
    p o.zz, o.zz(-1), o.zz(3, 4)
    q = Object.new
    q.define_singleton_method(:zz) { 0 }
    p q.zz
    p q.define_singleton_method(:zz) { |x = 5| t = x + 1; [t].map { |v| v + t } }
    p q.zz
  end

  # a block with a required parameter after an optional one
  def self.trailing
    o = Object.new
    o.define_singleton_method(:zz) { |x = 1, y = 5, z| [x, y, z] }
    p o.zz(7), o.zz(7, 8), o.zz(7, 8, 9)
    def o.zz(x = 2, y = 6, w = 0, z) = [x, y, w, z]
    p o.zz(7), o.zz(7, 8)
  end

  # a def that does not run, and an early return
  def self.unrun(on)
    o = Object.new
    def o.zz(a) = a < 0 ? :neg : a
    p o.zz(-1), o.zz(2)
    if on
      def o.zz(a, b = 2)
        return [:neg, b] if a < 0
        a + b
      end
    end
    p o.zz(-1), o.zz(2)
  end
end

module Again
  # an `each`, whose enumerator runs the first with a block of its own
  def self.enumerated
    o = Object.new
    def o.each = 3.times { |i| yield i }
    def o.each(n = 2, &b) = b
    p o.each { 1 }.call
    q = Object.new
    def q.run
      return to_enum(:run) unless block_given?
      3.times { |i| yield i }
    end
    def q.run(n = 2, &b) = b
    p q.run { 1 }.call
  end
end

Again.enumerated
Again.optional
Again.others
Again.over
Again.ahead
Again.spelled
Again.trailing
Again.unrun(false)
Again.unrun(true)

# block_given? in a block asks of the method around it
asker = Object.new
def asker.ask = 0
asker.define_singleton_method(:ask) { |x = 5| block_given? }
p asker.ask { 1 }

# a parameter of the program's own with a name the guard uses
named = Object.new
def named.off = 0
def named.off(__sg_off = 5) = __sg_off
p named.off, named.off(9)
class Off; def off = 0; end
over = Off.new
def over.off(__sg_off = 5, __sg_no0 = 6) = [__sg_off, __sg_no0]
p over.off, over.off(9), over.off(9, 8)
