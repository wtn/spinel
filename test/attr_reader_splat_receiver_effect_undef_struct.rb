# a reader called with a splat evaluates its receiver once, ahead of the read; an undef'd Struct reader stays undefined for it
class Held
  attr_reader :fmt
  def initialize = @fmt = :held
end
def make = (puts "make"; Held.new)
none = [1][1..]
p make.fmt(*none)
some = [1]
begin
  make.fmt(*some)
rescue ArgumentError => e
  p e.message
end

Record = Struct.new(:value)
class Record
  undef value
end
r = [Record.new(1), 5].first
begin
  p r.value(*none)
rescue NoMethodError => e
  p e.class
end
