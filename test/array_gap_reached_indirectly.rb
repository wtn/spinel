# A write past the end of an Integer or Float Array leaves nil in the gap,
# also where the Array is reached through const_get with a literal name, an
# attribute of a receiver of several classes, or the value of a called Proc
# or Method.

class Table
  SYM = [1]
  STR = [1]
  LOCAL = [1]
  READ = [1]
  FLOAT = [1.5]
  FULL = [1, 2, 3]
end
TOP = [1]

Table.const_get(:SYM)[2] = 2
p Table::SYM.map { |x| x }
Table::SYM.each { |x| p x }

Table.const_get("STR")[2] = 2
p Table::STR.map { |x| x }

t = Table.const_get(:LOCAL)
t[2] = 2
p Table::LOCAL.map { |x| x }

Table::READ[2] = 2
p Table.const_get(:READ).map { |x| x }

Table.const_get(:FLOAT)[2] = 2.5
p Table::FLOAT.map { |x| x }

Object.const_get(:TOP)[2] = 2
p TOP.map { |x| x }

Table.const_get(:FULL)[1] = 5
p Table::FULL.map { |x| x + 1 }

class Left
  attr_reader :list
  def initialize(list) = @list = list
end

class Right
  attr_reader :list
  def initialize(list) = @list = list
end

class Third
  attr_reader :list
  def initialize = @list = [7.5]
end

a = [1]
b = [3]
pair = [Left.new(a), Right.new(b)]
pair.each { |o| o.list[2] = 2 }
p a.map { |x| x }, b.map { |x| x }
pair.each { |o| p o.list.map { |x| x } }

floats = [Third.new, Left.new([4])]
floats.each { |o| o.list[2] = 2.5 if o.is_a?(Third) }
p floats[0].list.map { |x| x }

made = -> { l = [1]; l[2] = 2; l }
p made.call.map { |x| x }
p made.().map { |x| x }
made.call.each { |x| p x }

sized = lambda { |n| l = [1]; l[n] = 2; l }
sized.call(3).each { |x| p x }

early = lambda do |n|
  l = [1]
  l[2] = 2
  return l if n > 0
  [9]
end
p early.call(1).map { |x| x }

skip = proc do |n|
  l = [1]
  l[2] = 2
  next l if n > 0
  [9]
end
p skip.call(1).map { |x| x }

held = [1]
get = -> { held }
held[2] = 2
p get.call.map { |x| x }

written = [1]
give = -> { written }
give.call[2] = 2
p written.map { |x| x }

def built = (l = [1]; l[2] = 2; l)
p method(:built).call.map { |x| x }

full = -> { [1, 2, 3] }
p full.call.map { |x| x + 1 }
