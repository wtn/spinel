# A == of true with a Range alone as its argument answers from the program's def.
t = ARGV.empty?
in_lambda = -> { t == (1..2) }
class TrueClass
  def ==(other) = other.first == 1
end
p t == (1..2), t == (3..4), in_lambda.call
