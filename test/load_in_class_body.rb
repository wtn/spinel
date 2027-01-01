# A load in a class or module body runs the file at the top level, where the statement stands.
class Shop
  x = 1
  puts "before"
  load "#{__dir__}/load_in_class_body/shop.rb"
  puts "after"
  p x, Rate
  def price = total(2)
end
p Shop.new.price, Shop.const_defined?(:Rate, false)

# The names alone, as a String or Symbol, define nothing.
puts "File"
p :__dir__

class Counter
  load "#{__dir__}/load_in_class_body/part.rb"
  p STEP
end
p Counter.new.step

module Outer
  class Deep
    p(load(File.join(__dir__, "load_in_class_body", "inner.rb")))
  end
end
p Inner.new.hi

class Selfish
  self.load "#{__dir__}/load_in_class_body/selfish.rb"
  p GIVEN
end

module Missing
  begin
    load "/nonexistent/load_in_class_body.rb"
  rescue LoadError => e
    p e.class
  end
end
