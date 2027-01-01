# a keyword (or positional) handed an empty literal by one call and a value of
# another kind by another holds both

def req(o:) = o
p req(o: []), req(o: 5)

def hsh(o:) = o
p hsh(o: {}), hsh(o: 5)

def str(o:) = o
p str(o: ""), str(o: 5)

def late(o:) = o
p late(o: 5), late(o: [])

def sym(o:) = o
p sym(o: []), sym(o: :s)

def opt(o: 1) = o
p opt(o: []), opt(o: {}), opt

def rest(**opts) = opts[:o]
p rest(o: []), rest(o: 5)

def two(a:, b:) = [a, b]
p two(a: [], b: {}), two(a: 1, b: "x")

class Box
  def initialize(o:) = @o = o
  attr_reader :o
end
p Box.new(o: []).o, Box.new(o: 5).o

Pair = Struct.new(:o, keyword_init: true)
p Pair.new(o: []).o, Pair.new(o: 5).o

def grows(o:)
  o << 1 if o.is_a?(Array)
  o
end
p grows(o: []), grows(o: 5)

def held(o:) = o
empty = {}
p held(o: 5), held(o: empty)

# a {} and a [] handed on from one keyword method to another
def kind_of(o:) = (case o when Hash then :h else :e end)
def hand_on(o:) = kind_of(o: o)
p hand_on(o: {}), hand_on(o: [])

# and through super
class Base; def m(o:) = (case o when Hash then :h else :e end); end
class Sub < Base; def m(o:) = super(o: o); end
p Sub.new.m(o: {}), Sub.new.m(o: [])
