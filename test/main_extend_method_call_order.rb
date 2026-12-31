# A bare call in a method or a block answers with what main has extended
# by the time it runs.
module K
  def ns(n) = "K #{n}"
end

def go = ns(1)

extend K
p go
[1].each { p ns(2) }
later = -> { ns(3) }
p later.()

module Late
  def last(n) = "Late #{n}"
end

def tail = last(4)

extend Late
p tail
module Other
  def other(n) = "Other #{n}"
end
extend Other
p go
p other(5)
