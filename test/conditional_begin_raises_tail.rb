# A begin that always raises, last in parentheses in one arm of an if, and beside a nil arm of a case/in.
class Box
  attr_accessor :x
end

def arm(b)
  if b.x == 5
    p 0
    3
  else
    (p 2; begin; b.x.foo; ensure; p 3; end)
  end
end

def words(b)
  if b.x == 5
    p 0
    "five"
  else
    (p 2; (p 4; begin; b.x.foo; rescue ArgumentError; raise; end))
  end
end

def match(b)
  case b.x
  in 5 then nil
  else begin; b.x.foo; ensure; p :e; end
  end
end

b = Box.new
b.x = 5
p arm(b), words(b), match(b)
b.x = 6
p((arm(b) rescue $!.name))
p((words(b) rescue $!.name))
p((match(b) rescue $!.name))
