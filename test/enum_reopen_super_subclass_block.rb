class Array
  def who = [:arr, super]
end

module Enumerable
  def who = [self.class, size]
end

class MyD < Array
  def who = [:myd, super(&nil)]
end

class MyE < Array
  def who = [:mye, super() { 1 }]
end

p MyD.new([1]).who
p MyE.new([1]).who
p [1, 2].who
