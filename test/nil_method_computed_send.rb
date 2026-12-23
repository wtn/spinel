# A send of a computed name, which a reopened NilClass has too, on the value
# that is there.
class NilClass
  def succ = :nil_succ
  def empty? = :nil_empty
end

def int(i) = i > 0 ? 3 : nil
def text(i) = i > 0 ? "x" : nil

name = [:succ, :to_s][ARGV.size]
p int(1).send(name)
name = [:empty?, :to_s][ARGV.size]
p text(1).send(name)
