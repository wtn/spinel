# a safe call of a method one exception class keeps private
class KeyError
  private def sec = 1
  private def fl = 1.5
end
class IOError
  def sec = 2
  def fl = 2.5
end
class Sub < KeyError
  def sec = 3
end
class ArgumentError
  private def only = 4
end
begin; raise IOError, "x"; rescue => e; p e&.sec, e&.fl, e.sec, e.fl; x = e&.sec; p x, e&.sec.to_s, e&.fl.to_i; end
y = IOError.new("x")
p y&.sec, y&.sec.nil?, y.sec + 1
p Sub.new("s")&.sec
z = KeyError.new("k")
begin; p z&.sec; rescue NoMethodError => ex; puts ex.message; end
begin; z&.fl; rescue NoMethodError => ex; puts ex.message; end
a = ArgumentError.new("a")
begin; p a&.only; rescue NoMethodError => ex; puts ex.message; end
n = [y, nil][ARGV.size + 1]
p n&.sec
