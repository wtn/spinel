# Numeric's and Object's methods on a number: an undef in the number's own class, a default that reads self,
# and a yielding method called by its alias.

class Numeric
  def probe = 1
  def own_default(a = self, k: self) = [a, k]
  def next_one(a = self + 1) = a
  def each_part(a)
    yield a, self
  end
  alias parts each_part
  def maybe = block_given? ? yield(3) : self
  alias_method :perhaps, :maybe
end

class Object
  def rooted = 2
  def once
    yield 1
  end
  alias one_time once
end

class NilClass
  def nil_default(a = self) = a
end

p 2i.probe, 2.probe
class Rational
  undef probe
  undef_method :rooted
  undef floor
end
class Float
  undef probe
end
class String
  undef rooted
end

p((3r.probe rescue $!.message))
p((3r.rooted rescue $!.message))
p((3r.floor rescue $!.message))
p((2.5.probe rescue $!.message))
p(("s".rooted rescue $!.message))
p 2.probe, 2i.probe, 2.5.rooted, :a.rooted, 3r.ceil
p([3r, 2i, 2, 2.5].map { |x| x.probe rescue $!.class })

p 3r.own_default, 2i.own_default, 2.own_default, 2.5.own_default
p 3r.own_default(4), 2.own_default(k: 5), 3r.next_one, 2.5.next_one
p nil.nil_default, nil.nil_default(6)

p(3r.parts(4) { |x, y| [x, y] }, 2i.parts(5) { |x, y| [x, y] }, 7.parts(6) { |x, y| [x, y] })
p 3r.perhaps, 7.perhaps, 2.5.perhaps { |x| x * 2 }
p(3.one_time { |x| x + 1 }, "s".one_time { |x| x }, 3r.one_time { |x| x })
