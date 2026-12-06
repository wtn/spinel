# A class-body statement that calls a method of a reopened Module runs it,
# where the program also calls a Module method with a receiver (a macro
# defined in `class Module` and used in class bodies)
class Module
  def mark(n) = (@marks ||= []) << n
  def marks = @marks
  def say(x) = puts("say #{x}")
  def hi = "hi"
  def reg(n) = ($reg ||= []) << [name, n]
end

class Bar
  mark :a
  say 1
  reg :a
  mark :b
  p @marks
end

class Baz
  x = mark :c
  mark :d
end

p Bar.marks
p Baz.marks
p Bar.mark(:e)
p Bar.hi
p $reg
