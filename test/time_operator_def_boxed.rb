# A Time whose reopening defines + or - with a def answers it on a boxed
# receiver, and the builtin the def reaches through an alias still runs.
class Time
  alias_method :old_plus, :+
  alias_method :old_minus, :-
  def +(o) = o == 100 ? 7 : old_plus(o)
  def -(o) = o == 100 ? :m : old_minus(o)
end

x = [Time.at(10), 5][ARGV.size]
p x + 100
p (x + 1).to_i
p x - 100
p (x - 1).to_i
p x - Time.at(4)
