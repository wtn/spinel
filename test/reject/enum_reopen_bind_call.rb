module Enumerable
  def twice = map { |x| x * 2 }
end

p Enumerable.instance_method(:twice).bind_call([4])
