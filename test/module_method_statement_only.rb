# A `class Module` or `class Class` method called as a statement of a class
# body runs, also where no other call reaches it: the program's only use of
# a method of Module is a macro in a class body.
class Module
  def say(x) = puts("say #{x}")
  def mark(n) = (@marks ||= []) << n
  def twice(x) = (say x; say x)
end

class Class
  def tag(x) = puts("tag #{x}")
end

class Bar
  say 1
  mark :a
  mark :b
  twice 5
  tag 6
  p @marks
end

module Helper
  say 2
end

p :done
