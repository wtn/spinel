# `loop` in a class whose subclass defines loop and is never created
class Counter
  def first = loop { break 5 }
  def ratio = loop { break 1.5 }
  def count
    i = 0
    loop { i += 1; break i if i > 3 }
  end
  def held
    @held = loop { break 2 }
    @held + 1
  end
  def early
    return loop { break 6 } if @held
    7
  end
end
class Quiet < Counter
  def loop(&block) = nil
end
c = Counter.new
p c.first, c.ratio, c.count + 1, c.held, c.early

# beside a subclass that is created, each object runs its own
class Ticker
  def go = loop { break 5 }
end
class Still < Ticker
  def loop(&block) = nil
end
class Once < Ticker
  def loop = yield
end
p Ticker.new.go, Still.new.go, Once.new.go

# a method of the program that yields, beside an override never created
class Base
  def each_one = yield(4)
  def go = each_one { |x| break x }
end
class Unmade < Base
  def each_one(&block) = nil
end
p Base.new.go
