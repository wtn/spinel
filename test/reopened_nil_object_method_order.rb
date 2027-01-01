# A method nil has from Object, asked in a proc, a lambda and a method ahead of
# the program's def of it in NilClass.
def kept(&b) = b
def frozen = nil.frozen?
asks = [kept { nil.hash == 5 }, kept { nil.frozen? }, kept { nil.itself }, -> { nil.is_a?(Integer) }, proc { nil.eql?(3) }, proc { nil != 3 }, proc { nil.dup }]
show = -> { p asks.map(&:call), frozen }

show.call
class NilClass
  def hash = 5
  def frozen? = :asked
  def itself = :me
  def is_a?(other) = true
  def eql?(other) = true
  def !=(other) = false
  def dup = :copy
end
show.call
