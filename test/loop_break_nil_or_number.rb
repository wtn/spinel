# a loop answers the value of its break, nil included, where that value is an Integer or a Float that may be nil
def int(k) = k > 5 ? nil : k
def flo(k) = k > 5 ? nil : k * 1.5
def show(v) = p(v)

def arm(k)
  loop { break(k > 5 ? nil : 7) }
end
p arm(9), arm(1)

def call(k) = loop { break int(k) }
def call_float(k) = loop { break flo(k) }
p call(1), call(9), call_float(1), call_float(9)

def search(list, k) = loop { break list.index(k) }
p search([1, 2, 3], 3), search([1, 2, 3], 9)

# the value goes on into a variable, an argument, an Array, a condition
def assigned(k)
  x = loop { break int(k) }
  show(x)
  x ? x + 1 : -1
end
p assigned(1), assigned(9)
show(loop { break int(9) })
p [loop { break int(9) }, 2]
p loop { break int(9) } || 5, loop { break int(9) }.nil?, loop { break int(2) } == 2
p loop { break int(9) }&.succ, loop { break int(2) }&.succ
puts "<#{loop { break int(9) }}>"

begin
  p loop { break int(2) } + 1
  p loop { break int(9) } + 1
rescue NoMethodError
  puts "nil has no +"
end

# more than one break, next, a loop in a loop
def counted(k)
  i = 0
  loop do
    i += 1
    next i if i < 3
    break 1 if i == 9
    break int(k) if i == 4
  end
end
p counted(1), counted(9)

def nested(k)
  loop do
    i = loop { break 4 }
    break loop { break int(k + i) }
  end
end
p nested(1), nested(9)

# an ensure on the way out, with a break of its own or a loop
def ensured(k)
  loop do
    begin
      break int(k)
    ensure
      loop { break int(1) }
      break int(k - 5) if k > 6
    end
  end
end
p ensured(2), ensured(6), ensured(9), ensured(12)

def rescued(k)
  i = 0
  loop do
    raise "again" if i == 0
    break int(k)
  rescue RuntimeError
    i += 1
  end
end
p rescued(1), rescued(9)

# a StopIteration raised in the body
def stopped(k)
  loop do
    raise StopIteration if k == 2
    break int(k)
  end
end
p stopped(1), stopped(2), stopped(9)

def down(k) = loop { break(k > 5 ? nil : k < 2 ? 1 : down(k - 1)) }
p down(4), down(9)

class Box
  attr_reader :v
  def initialize(k) = @v = loop { break(k > 5 ? nil : k) }
end
p Box.new(1).v, Box.new(9).v
p Object.new.instance_exec(9) { |k| loop { break int(k) } }
