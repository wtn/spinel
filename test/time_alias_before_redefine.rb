class Time
  alias_method :ti, :to_i
  def to_i = 99
  alias_method :ts, :strftime
  def strftime(f) = "redefined"
end

class Own
  def ti = :own_ti
  def to_i = :own_i
end

k = ARGV.size
x = [Time.at(4).utc, 5][k]
p x.ti, x.to_i, x.ts("%Y"), x.strftime("%Y")
y = [Own.new, Time.at(4).utc][k]
p y.ti, y.to_i
t = Time.at(4).utc
p t.ti, t.to_i, t.ts("%Y"), t.strftime("%Y")

