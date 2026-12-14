module Enumerable
  def twice = map { |x| x * 2 }
end

S = Struct.new(:a, :b)
p S.new(1, 2).twice
