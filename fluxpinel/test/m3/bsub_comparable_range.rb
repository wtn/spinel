# between? and clamp of an instance of a class under Array, Hash or String
# that includes Comparable answer from the <=> of the class.
class Ranked < Array
  include Comparable
  attr_reader :rank
  def initialize(rank)
    super()
    @rank = rank
  end
  def <=>(other) = rank <=> other.rank
end

lo = Ranked.new(1)
mid = Ranked.new(2)
hi = Ranked.new(3)
p mid.between?(lo, hi), hi.between?(lo, mid), lo.between?(mid, hi)
p mid.clamp(lo, hi).rank, hi.clamp(lo, mid).rank, lo.clamp(mid, hi).rank
p mid.clamp(lo..hi).rank
p mid.clamp(lo, hi).equal?(mid)

class Level < Hash
  include Comparable
  attr_reader :n
  def initialize(n)
    super()
    @n = n
  end
  def <=>(other) = n <=> other.n
end
p Level.new(2).between?(Level.new(1), Level.new(3))
p Level.new(5).clamp(Level.new(1), Level.new(3)).n

class Short < String
  include Comparable
  def <=>(other) = to_s.size <=> other.to_s.size
end
p Short.new("ab").between?(Short.new("a"), Short.new("abc"))
p Short.new("abcd").clamp(Short.new("a"), Short.new("abc"))

class Plain < Array; end
begin
  Plain.new.between?(1, 2)
rescue NoMethodError => e
  p e.name
end
