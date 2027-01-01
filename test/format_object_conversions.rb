# A format takes an object by its to_str (%d, %c), to_hash (a named reference) and to_ary (the list).
class Text
  def to_str = "12"
end

class Options
  def to_hash
    puts "to_hash"
    {k: 1.5, n: 4}
  end
end

class Pair
  def to_ary = [1, 2]
end

class Single
  def to_ary = nil
  def to_s = "single"
end

class Wrong
  def to_ary = 5
  def to_hash = 5
  def to_str = 5
end

def show
  p yield
rescue TypeError, ArgumentError => e
  puts "#{e.class}: #{e.message}"
end

show { "%d" % Text.new }
show { format("%x %c", Text.new, Text.new) }
show { "%<k>.1f %<n>d" % Options.new }
show { format("%{k}", Options.new) }
show { "%d %d" % Pair.new }
show { "%s" % Single.new }
show { "%d" % [Pair.new] }
show { "%d" % Wrong.new }
show { format("%<k>d", Wrong.new) }
show { format("%d", Wrong.new) }

# a format and an argument known only at run time
formats = ["%d-%d", "%<n>d", 5]
values = [Pair.new, Options.new, 3]
3.times { |i| show { formats[i] % values[i] } }

# an operator write of a String in a global, a class variable and an instance variable
$f = "%d|"
$f %= Text.new
p $f
$f *= 2
p $f, ($f %= 1)

class Slots
  @@line = "%s,"
  def initialize = @line = "%s;"

  def go
    @@line %= "a"
    @line %= "b"
    @@line *= 2
    @line %= nil
    [@@line, @line]
  end
end
p Slots.new.go

# a global that an argument writes: the receiver is the value read first
def rebound
  $g = "o|"
  $g *= ($g = +"ch"; 2)
  p $g
  $g = "o|"
  p $g * ($g = +"ch"; 2), $g.center(($g = +"q"; 4))
  $g = [1, 2]
  p $g + ($g = [7]; [3]), $g
  $g = nil
end
rebound
