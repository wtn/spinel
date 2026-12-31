# a chunk of the program on a builtin class comes first
class Array
  def chunk = :own
end
p [1].chunk { }, (1..2).chunk { 1 }.to_a

module Enumerable
  def chunk = :enumerable
end
p (1..2).chunk { }
