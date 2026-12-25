# spinel: not-cruby -- a method called both ahead of the reopening and after it runs the added method each time; CRuby's first call answers 2
def size_of(x) = p(x.size)
class Before
  size_of([[1, 2].each, 2][ARGV.size])
end
class Enumerator
  def size = 99
end
size_of([[1, 2].each, 2][ARGV.size])
