class Base
  def say = puts("said")
  def show = print("shown\n")
  def form = printf("%d\n", 7)

  def held
    x = puts("held")
    x
  end

  def pick(c) = c ? puts("picked") : 3

  def leave(c)
    return puts("left") if c
    4
  end

  def shown = print("x\n").inspect
  def number = Integer("42") + 1
  def half = Float("1.5")

  def counted
    x = Integer("6")
    x * 7
  end

  def once = loop { break 5 }
end

class Never < Base
  def puts(*) = 5
  def print(*) = [1]
  def printf(*) = "s"
  def Integer(*) = nil
  def Float(*) = nil
  def loop(*) = nil
end

b = Base.new
p b.say
p b.show
p b.form
p b.held
p b.pick(true), b.pick(false)
p b.leave(true), b.leave(false)
p b.shown
p b.number, b.half, b.counted, b.once
