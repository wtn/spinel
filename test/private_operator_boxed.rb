# A private or protected operator refuses a call on a boxed receiver, after
# the argument has run; a call on self and a send still reach it.
def try(name)
  puts "#{name}: #{yield.inspect}"
rescue NoMethodError => e
  puts "#{name}: #{e.message} #{e.args.inspect}"
end

class Object
  private def <(other) = :less
  def under(other) = self < other
end

class Box
  private def +(other) = :plus
  private def &(other) = :and
  private def <<(other) = :push
  private def <=>(other) = 0
  private def ==(other) = true
  protected def *(other) = :times
  def own(other) = [self + other, self & other, self << other, self == other]
  def times(other) = other * 2
end

none = [nil, 1][0]
box = [Box.new, 1][0]
int = [Box.new, 1][1]
str = [Box.new, +"ab"][1]

try("nil <") { none < 1 }
try("nil < nil") { none < nil }
try("box <") { box < 1 }
try("int <") { int < 2 }
try("nil under") { none.under(1) }
try("nil send") { none.send(:<, 1) }
try("box +") { box + (puts "argument"; 3) }
try("box &") { box & 1 }
try("box <<") { box << "a" }
try("box <=>") { box <=> 1 }
try("box ==") { box == 1 }
try("box *") { box * 2 }
try("box own") { box.own(1) }
try("box times") { box.times(box) }
try("box send") { box.send(:+, 1) }
try("sort") { [box, box].sort.size }
try("include") { [box].include?(5) }
try("int +") { int + (int + (int + int)) }
try("str <<") { str << "cd" << "e" }
try("str ==") { str == "abcde" }
