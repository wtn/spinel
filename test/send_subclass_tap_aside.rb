# where the program could tell a def above the override from Kernel's own, the
# call keeps Kernel's: a block that breaks, method(:tap) and
# method_defined?(:tap, false)
class Page
  def go = tap { |x| break 3 }
  def plain = self.then { 5 }
end
class Home < Page
  def tap = [:own, yield(9)]
  def then = :own
end

p Page.new.go
p Page.new.method(:tap).owner
p Page.method_defined?(:tap, false)
p Page.new.plain, Home.new.plain
