# Array(o) ahead of the class's own to_a: Enumerable's, which the class includes.
class Listing
  include Enumerable
  def each
    yield 1
    yield [2, 3]
    yield 4, 5
  end
end
p Array(Listing.new)
class Listing; def to_a = [7, 8]; end
p Array(Listing.new), Listing.new.to_a
