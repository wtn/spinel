# A == of false with a Hash alone as its argument answers from the program's def.
f = !ARGV.empty?
in_lambda = -> { f == { a: 1 } }
class FalseClass
  def ==(other) = other.size == 1
end
p f == { a: 1 }, f == { a: 1, b: 2 }, in_lambda.call
