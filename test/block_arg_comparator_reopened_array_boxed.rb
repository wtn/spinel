# A boxed receiver with a boxed `&` argument, in a program that reopens
# Array with a sort of its own: that method takes the block as written.
class Array
  def sort(&b) = [:own_array_sort, b.call(7), b.lambda?]
end
class Bag
  def sort(&b) = [:own_bag_sort, b.call(1)]
end
xs = [[3, 1, 2], Bag.new]
one = [->(x) { x + 1 }, 1][0]
xs.each { |v| p v.sort(&one) }
