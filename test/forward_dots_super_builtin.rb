# A `(...)` method whose super reaches a builtin, called with different
# argument counts, keywords and blocks.

class Buf < String
  def encode(...)
    Buf.new(super)
  end

  def center(...) = "<" + super + ">"

  def sub(pat, ...) = super

  def gsub(...) = super(...)
end

b = Buf.new("héllo")
p b.encode("US-ASCII", undef: :replace)
p b.encode("US-ASCII", undef: :replace, replace: "*")
p b.encode("US-ASCII", "UTF-8", undef: :replace)
p b.encode.class
p b.center(9, "*")
p b.center(9)
p b.sub("l", "L")
p b.sub("l") { |m| m.upcase + "!" }
p b.gsub("l", "L")
p b.gsub("l") { "_" }

class H < Hash
  def merge(...) = super

  def fetch(...)
    super
  end
end

h = H.new
h[:a] = 0
p h.merge(b: 1)
p h.merge({c: 2}, {d: 3})
p h.fetch(:a)
p h.fetch(:z, 9)
p h.fetch(:y) { |k| k.to_s }

class A < Array
  def push(...) = super
  def first(...) = super
end

a = A.new
a.push(1)
a.push(2, 3)
a.push(k: 1)
p a
p a.first
p a.first(2)
